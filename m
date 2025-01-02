From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alphafold3: init at 3.0.0-unstable-2024-12-20
Date: Thu, 02 Jan 2025 15:11:23 +0000
Message-ID: <370254.rc1900973974@nixpkgs.nixlore.dev>
In-Reply-To: <370254.rc1900957377@nixpkgs.nixlore.dev>
References: <370254@nixpkgs.nixlore.dev> <370254.rc1900957377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370254#discussion_r1900973974
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alphafold3/add-shebang.patch b/pkgs/by-name/al/alphafold3/add-shebang.patch
> @@ -0,0 +1,9 @@
> +diff --git a/run_alphafold.py b/run_alphafold.py
> +index 5e76b03..50eeda2 100644
> +--- a/run_alphafold.py
> ++++ b/run_alphafold.py
> +@@ -1,3 +1,4 @@
> ++#!/usr/bin/env python

`patchShebangs` is only useful for shebangs that already exist.
There is no shebang in this target file.
