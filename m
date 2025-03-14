From: "L0L1P0P1" <L0L1P0P1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.manimgl: 1.7.2
Date: Fri, 14 Mar 2025 22:16:53 +0000
Message-ID: <389779.rc1996364242@nixpkgs.nixlore.dev>
In-Reply-To: <389779.rc1996085177@nixpkgs.nixlore.dev>
References: <389779@nixpkgs.nixlore.dev> <389779.rc1996085177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389779#discussion_r1996364242
X-GitHub-Login: L0L1P0P1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manimgl/default.nix b/pkgs/development/python-modules/manimgl/default.nix
> @@ -0,0 +1,265 @@
> [...]
> +      cbfonts-fd
> +    ]
> +  );
> +in
> +buildPythonPackage rec {
> +  pname = "manimgl";
> +  pyproject = true;
> +  version = "1.7.1";

what do you suggest i do? because setting the tag to 1.7.2 would just fetch a source code that is 1.7.1 . Is there another way to get the source from github?
