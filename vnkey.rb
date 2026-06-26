class Vnkey < Formula
  desc "Điểm dừng cuối cùng của bộ gõ tiếng Việt dành cho lập trình viên"
  homepage "https://github.com/hoquangthaiholy/vnkey"
  url "https://github.com/hoquangthaiholy/vnkey/releases/download/v1.0.0-beta/VNKey_1.0.0-beta_universal.tar.gz"
  # Mã SHA256 này sẽ được GitHub Action tự động tính toán và cập nhật khi bạn release bản mới
  sha256 "8762883efc5ffba06052c119c3e6dc31924a6f0a8b90fd6f23d05" 
  license "MIT"

  depends_on :macos

  def install
    # Sao chép file app bundle vào thư mục cài đặt của Homebrew
    prefix.install "VNKey.app"
    
    # Tạo một lệnh shell nhỏ trong bin để có thể mở app bằng cách gõ `vnkey` trên Terminal
    (bin/"vnkey").write <<~EOS
      #!/bin/bash
      open "#{prefix}/VNKey.app"
    EOS
  end

  def caveats
    <<~EOS
      Ứng dụng VNKey đã được cài đặt! Bạn có thể kích hoạt bằng cách:
        1. Tìm và mở "VNKey" trong Launchpad / Spotlight.
        2. Hoặc chạy lệnh `vnkey` trên Terminal.

      Lưu ý: VNKey cần được cấp quyền Trợ năng (Accessibility) trong Cài đặt Hệ thống để nhận diện phím gõ tiếng Việt.
    EOS
  end

  test do
    assert_predicate prefix/"VNKey.app", :exist?
  end
end
