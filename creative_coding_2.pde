int[] orders = {
  2,2,2,3,14,1,1,2,2,2,2,3,5,3,2,2,1,18,17,2,2,1,
  18,2,1,2,4,2,3,7,2,9,8,2,2,1,8,16,3,1,2,2,2,2,2,
  2,2,2,1,3,1,2,2,
  1,2,2,2,2,4,4,5,4,1,2,2,2,3,3,2,2,2,2,16,3,1,17,1,
  1,3,2,2,2,2,16,18,7,9,2,2,3,2,1,1,2,
  3,2,2,1,14,2,2,2
};

int[] codes = {1, 2, 3, 4, 5, 7, 8, 9, 14, 16, 17, 18};
int[] counts = new int[12];

void setup() {
  size(900, 500);
}

void draw() {
  background(255);

  // count the orders
  for (int i = 0; i < 12; i++) {
    counts[i] = 0;
  }
  for (int n = 0; n < orders.length; n++) {
    for (int i = 0; i < 12; i++) {
      if (orders[n] == codes[i]) {
        counts[i]++;
      }
    }
  }

  // draw the bars
  for (int i = 0; i < 12; i++) {
    fill(70, 130, 200);
    rect(30 + i * 70, 400 - counts[i] * 6, 50, counts[i] * 6);
    fill(0);
    text(str(counts[i]), 45 + i * 70, 390 - counts[i] * 6);
    text(str(codes[i]), 45 + i * 70, 420);
  }
}
