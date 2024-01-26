From: "aktaboot" <aktaboot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AMD graphical glitch on newer kernels (6.7+)
Date: Fri, 26 Jan 2024 21:41:54 +0000
Message-ID: <284111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284111
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug



A graphical glitch that happens semi-randomly, something that may be triggering it is moving a window from a Screen to another, the glitch can come and go for while moving windows but once it has been triggered a first time, it stays.
 
I can say with confidence that this bug started happening after the 6.7 kernel release, and only on the newer kernels (after triggering it many times and it not being triggered when i launch an lts kernel, when my workload has been practically the same)

Couldn't find anything alarming when reading the systemd journal

Unfortunately, also couldn't find something related on https://bugs.kde.org/

 ```
Operating System: NixOS 24.05
KDE Plasma Version: 5.27.10
KDE Frameworks Version: 5.113.0
Qt Version: 5.15.12
Kernel Version: 6.7.1
Graphics Platform: Wayland
Processors: 16 × AMD Ryzen 7 7840U w/ Radeon 780M Graphics
Memory: 30.6 GiB of RAM
Graphics Processor: AMD Radeon Graphics
 ```

### Screenshots

Not really a screenshot, it's a picture of the screen since the glitch is not visible on screenshots.
It does however appear on both of the connected displays (one of which is the laptops internal display), but not necessarily both at the same time.

![glitch](https://github.com/NixOS/nixpkgs/assets/120214979/2823951a-60ba-4431-8f51-81878130ea14)


### Notify maintainers
Not sure exactly who to ping, I think @K900 might be concerned (sorry if not) I couldn't find the plasma default.nix


---

Add a :+1: [reaction] to [issues you find important].

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284111
