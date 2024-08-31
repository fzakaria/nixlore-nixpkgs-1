From: "Cal-Nine" <Cal-Nine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Krita GUI too small and glitchy
Date: Sat, 31 Aug 2024 00:23:05 +0000
Message-ID: <338504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338504
X-GitHub-Login: Cal-Nine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Krita GUI interface too small in KDE Plasma and has glitches where elements are cropped.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open Krita while using KDE Plasma
2. Observe interface size – too small, with glitches
3. Open Krita using `env QT_AUTO_SCREEN_SCALE_FACTOR=1 krita` or alter the exec line in the .desktop to `Exec=env QT_AUTO_SCREEN_SCALE_FACTOR=1 krita %F`
4. Observe interface size

### Expected behavior
Krita interface appears normal without needing to adjust auto scale factor.

### Screenshots
All screenshots use a 4K monitor with 120% global scaling in KDE Plasma.
Default Install: (note cut off text in splash screen)
![Default Install 2](https://github.com/user-attachments/assets/7bd7b357-7b03-421b-a47d-d34678bf8f45)
![Default Install](https://github.com/user-attachments/assets/3db1bcaf-ed7b-42d5-9b1b-79d0879da53b)
With Fix:
![With Fix](https://github.com/user-attachments/assets/ed919576-85c8-40fc-b4b4-a050649c7d73)
![With Fix 2](https://github.com/user-attachments/assets/13b619ab-110e-4609-a5d5-6d42fe64cfdc)

### Additional context
I haven't tested Krita on any other distributions so I'm not sure if this is an issue unique to NixOS (or KDE Plasma) but it is also a problem for a Flatpak so it seems like a broader issue. But I don't know what the policy is on making these kinds of fixes with NixOS, so I thought I'd post here as well as open a bug report with KDE [here](https://bugs.kde.org/show_bug.cgi?id=492430).

### Notify maintainers
@abbradar @sifmelcara @nek0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338504
