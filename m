From: "lfdominguez" <lfdominguez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: On new versions of RustRover (Build #RR-233.14015.153) patchelf fail on native rust helper
Date: Thu, 29 Feb 2024 01:01:22 +0000
Message-ID: <292196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292196
X-GitHub-Login: lfdominguez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/16d9f67e6edb056d27c9e9f9685717f4c041a828/pkgs/applications/editors/jetbrains/default.nix#L244

This silently fail and get a hard time detecting the cause, because:
![image](https://github.com/NixOS/nixpkgs/assets/5604131/d8faee91-2cbb-4869-8956-e8643078ed79)

now seems that is statically linked:
![image](https://github.com/NixOS/nixpkgs/assets/5604131/2581cf90-7324-4e99-8d9e-eaf6b428c985)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292196
