From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] printrun: add missing platformdirs dependency
Date: Thu, 29 May 2025 16:47:25 +0000
Message-ID: <411882.rc2114355739@nixpkgs.nixlore.dev>
In-Reply-To: <411882.patch.1f1123878fec@nixpkgs.nixlore.dev>
References: <411882@nixpkgs.nixlore.dev> <411882.patch.1f1123878fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411882#discussion_r2114355739
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/printrun/package.nix b/pkgs/by-name/pr/printrun/package.nix
> @@ -21,33 +22,35 @@ python3Packages.buildPythonApplication rec {
>      sed -i -r "s|/usr(/local)?/share/|$out/share/|g" printrun/utils.py

Use `substituteInPlace`.
