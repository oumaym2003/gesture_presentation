from typing import Optional, Tuple


class Smoother:
    def __init__(self, alpha: float = 0.2) -> None:
        if not 0.0 < alpha <= 1.0:
            raise ValueError("alpha must be in the range (0, 1]")

        self.prev_x: Optional[float] = None
        self.prev_y: Optional[float] = None
        self.alpha = alpha

    def smooth(self, x: float, y: float) -> Tuple[float, float]:
        if self.prev_x is None or self.prev_y is None:
            self.prev_x, self.prev_y = x, y
            return x, y

        x = self.prev_x + self.alpha * (x - self.prev_x)
        y = self.prev_y + self.alpha * (y - self.prev_y)

        self.prev_x, self.prev_y = x, y
        return x, y