From: "abhillman" <abhillman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update jetbrains.rust-rover to 2024.1.4
Date: Sat, 13 Jul 2024 23:10:45 +0000
Message-ID: <326375.c2227133655@nixpkgs.nixlore.dev>
In-Reply-To: <326375@nixpkgs.nixlore.dev>
References: <326375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326375#issuecomment-2227133655
X-GitHub-Login: abhillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`aarch64-darwin`
```sh
$ uname -a
Darwin macos.local 24.0.0 Darwin Kernel Version 24.0.0: Thu Jun 20 20:38:19 PDT 2024; root:xnu-11215.0.115.501.3~1/RELEASE_ARM64_T6031 arm64
$ NIXPKGS_ALLOW_UNFREE=1 nix-shell -I nixpkgs=$(pwd) -p jetbrains.rust-rover
$ RustRover
```
https://github.com/user-attachments/assets/81e4d983-24ac-4c0b-a330-922edc144884
