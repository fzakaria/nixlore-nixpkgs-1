From: "bashfulrobot" <bashfulrobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zoom-us support notice for wayland screensharing - no longer can screenshare.
Date: Thu, 27 Jun 2024 17:31:50 +0000
Message-ID: <322970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322970
X-GitHub-Login: bashfulrobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I recently updated to the latest zoom-us version, and when I try to screen share, I get a support notice stating:

Zoom Workplace
Can not start share, we only support Wayland on GNOME with Ubuntu 17 and above, Fedora 25 and above, Debian 9 and
above, CentOS 8 and above, OpenSUSE Leap 15 and above, Oracle Linux 8 and above, RHEL 8 and above, Mageia 7 and
above,Rocky 8 and above, Arch Linux, AnterGos, Manjaro. If your 0S is not on the list, please use x11 instead.


### Steps To Reproduce
Steps to reproduce the behavior:
1. install latest
2. join meeting
3. try to share screen

### Expected behavior
A clear and concise description of what you expected to happen.

Be able to share my screen

### Screenshots
If applicable, add screenshots to help explain your problem.

![Screenshot from 2024-06-27 10-03-49](https://github.com/NixOS/nixpkgs/assets/10782881/da5bd0df-0f97-45d0-b802-79ad2f09c8e9)

### Additional context

I have noticed that the app crashes when notes are opened, and the sidebar just spins saying it is loading. I can work around that, and may install again to open separate tickets. 


### Notify maintainers

@danbst @tadfisher

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.6, NixOS, 24.11 (Vicuna), 24.11.20240624.2893f56`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.18.3`
 - nixpkgs: `/nix/store/bi5zxc0v5g6ylygdwyqzh280sccg3ykb-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/322970
