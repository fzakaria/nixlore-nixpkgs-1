From: "willy059" <willy059@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenRGB mouse detection with plugins
Date: Fri, 27 Dec 2024 22:11:11 +0000
Message-ID: <368658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368658
X-GitHub-Login: willy059
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

OS: NixOS 24.11.712007.d49da4c08359 (Vicuna) x86_64
Satanist Kernel: Linux 6.6.66

1 - using services.hardware.openrgb.enable = true; result a working openrgb app without plugins, Logitech keyboard + mouse correctly detected.

Mouse model Logitech G703
Keyboard model Logitech G810

2 - adding any packages to add plugins result loosing the mouse detection for OpenRGB
          Tryed with "openrgb-plugin-effects" and "openrgb-with-all-plugins" packages

## Steps To Reproduce

Steps to reproduce the behavior:

1. add services.hardware.openrgb.enable = true
2. add any openrgb plugins

## Expected behavior

A mouse detection as without plugins

## Additional context

uninstalling the plugin package is not enough, you have to disable the service, restart and re-enable it to regain mouse detection

## Captures
1. Without plugin
![Capture d’écran du 2024-12-28 18-58-23](https://github.com/user-attachments/assets/2485398d-4c07-4152-bfc2-1bf7a6d84819)

2. With plugin
![Capture d’écran du 2024-12-27 22-56-40](https://github.com/user-attachments/assets/9cfb8b43-28a7-4af5-9128-18a29ffdd95c)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368658
