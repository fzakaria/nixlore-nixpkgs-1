From: "mlyxshi" <mlyxshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: 4.9.3 -> 5.0.1
Date: Sat, 20 Apr 2024 10:19:30 +0000
Message-ID: <301553.c2067629474@nixpkgs.nixlore.dev>
In-Reply-To: <301553@nixpkgs.nixlore.dev>
References: <301553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301553#issuecomment-2067629474
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gvisor` doesn't support aarch64-linux now
```
error: Package ‘gvisor-20240401.0’ in /nix/store/v4pcs3nzx54m5bmxd39win0rgl2d2hbx-source/pkgs/by-name/gv/gvisor/package.nix:46 is not available on the requested hostPlatform:
         hostPlatform.config = "aarch64-unknown-linux-gnu"
         package.meta.platforms = [
           "x86_64-linux"
         ]

```
