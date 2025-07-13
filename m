From: "stupidcomputer" <stupidcomputer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libsForQt5.kdb
Date: Sun, 13 Jul 2025 05:12:04 +0000
Message-ID: <388419.c3066607718@nixpkgs.nixlore.dev>
In-Reply-To: <388419@nixpkgs.nixlore.dev>
References: <388419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388419#issuecomment-3066607718
X-GitHub-Login: stupidcomputer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm, this is still broken on 25.05 stable. I've attached my complete build log files if it's helpful.

[kdb-build.log](https://github.com/user-attachments/files/21202598/kdb-build.log)

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.36, NixOS, 25.05 (Warbler),
25.05.20250708.88983d4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/qgycgcsahrjgyjxyb48izl0lm7r02b80-source`
