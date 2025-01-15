From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] servo: 0-unstable-2024-09-09 -> 0-unstable-2025-01-14
Date: Wed, 15 Jan 2025 11:09:35 +0000
Message-ID: <373903.rc1916370702@nixpkgs.nixlore.dev>
In-Reply-To: <373903.rc1916357367@nixpkgs.nixlore.dev>
References: <373903@nixpkgs.nixlore.dev> <373903.rc1916357367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373903#discussion_r1916370702
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix

Remote builder fails with `executing '/nix/store/rm5cm7wk2a6y17gz52ymh39d5fzai2lv-bash-5.2p37/bin/bash': Exec format error`, but after sshing it builds the python env properly
