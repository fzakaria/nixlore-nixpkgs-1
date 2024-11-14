From: "Oudwins" <Oudwins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: code-cursor
Date: Thu, 14 Nov 2024 20:18:37 +0000
Message-ID: <309541.c2477331218@nixpkgs.nixlore.dev>
In-Reply-To: <309541@nixpkgs.nixlore.dev>
References: <309541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309541#issuecomment-2477331218
X-GitHub-Login: Oudwins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sarahec  I am unable to update it. Is the package broken or is it an issue on my end? Anyone else have this issue?

This is what the output of switching shows:
```nix
❯ sudo nixos-rebuild switch --flake .#
building the system configuration...
error: builder for '/nix/store/9dpwjd8lv1h60ikamd4hcipc3pb5ah8j-cursor-0.42.4-build-2410291z3bdg1dy-x86_64.AppImage.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://download.todesktop.com/230313mzl4w4u92/cursor-0.42.4-build-2410291z3bdg1dy-x86_64.AppImage
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >  31  155M   31 48.7M    0     0   185k      0  0:14:18  0:04:29  0:09:49 60015
       > curl: (92) HTTP/2 stream 1 was not closed cleanly: INTERNAL_ERROR (err 2)
       > error: cannot download cursor-0.42.4-build-2410291z3bdg1dy-x86_64.AppImage from any mirror
       For full logs, run 'nix log /nix/store/9dpwjd8lv1h60ikamd4hcipc3pb5ah8j-cursor-0.42.4-build-2410291z3bdg1dy-x86_64.AppImage.drv'.
error: 1 dependencies of derivation '/nix/store/zjx38r9imhm49xg60idv1jz515k9vkii-cursor-0.42.4-extracted.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6fln155vmhccwpn07w4djppqg6jbs0ws-cursor-0.42.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/a233i9dpalyyv40v5dq32qcv2na6gzwp-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/iwi8f5aim6wc2fpzy9m0l5xkdahai5cl-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4da7b3svsjk018khg1fna5xkb7pr78zc-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3s2869j6chfaqng63hjfk27rz70kqkbc-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gr8qdc61dccnnm8lylfhzm20cf8f20g3-nixos-system-nixos-24.05.20241110.9256f7c.drv' failed to build
```
