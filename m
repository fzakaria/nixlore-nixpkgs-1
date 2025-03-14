From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.manimgl: 1.7.2
Date: Fri, 14 Mar 2025 21:57:22 +0000
Message-ID: <389779.rc1996336734@nixpkgs.nixlore.dev>
In-Reply-To: <389779.rc1996085177@nixpkgs.nixlore.dev>
References: <389779@nixpkgs.nixlore.dev> <389779.rc1996085177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389779#discussion_r1996336734
X-GitHub-Login: osbm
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

I actually thought the same too. Its my first time using github's compare page. Its a bit counterintuitive but i think i got it. If you reverse the order of these tags the page makes you think that these two tags are identical....

Here are the changes between those two tags: https://github.com/3b1b/manim/compare/v1.7.1...v1.7.2
