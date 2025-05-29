From: "BlockListed" <BlockListed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] printrun: add missing platformdirs dependency
Date: Thu, 29 May 2025 18:19:57 +0000
Message-ID: <411882.rc2114508156@nixpkgs.nixlore.dev>
In-Reply-To: <411882.rc2114355739@nixpkgs.nixlore.dev>
References: <411882@nixpkgs.nixlore.dev> <411882.rc2114355739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411882#discussion_r2114508156
X-GitHub-Login: BlockListed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/printrun/package.nix b/pkgs/by-name/pr/printrun/package.nix
> @@ -21,33 +22,35 @@ python3Packages.buildPythonApplication rec {
>      sed -i -r "s|/usr(/local)?/share/|$out/share/|g" printrun/utils.py

I looked at printrun/utils.py, I couldn't find any hardcoded /usr paths and I found references to `sys.prefix`, so I'm guessing this is no longer needed.
