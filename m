From: "L0L1P0P1" <L0L1P0P1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.manimgl: 1.7.2
Date: Sat, 15 Mar 2025 08:56:55 +0000
Message-ID: <389779.rc1996676744@nixpkgs.nixlore.dev>
In-Reply-To: <389779.rc1996085177@nixpkgs.nixlore.dev>
References: <389779@nixpkgs.nixlore.dev> <389779.rc1996085177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389779#discussion_r1996676744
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

> The latest version is v1.7.2 i think we should just add that

I changed the version to the most recent commit on master branch of manimgl. But I am using commit hash rev for now because the commit tag for v1.7.2  gives the source for v1.7.1. I'll open an issue to 3b1b/manim for that as well, if there isn't any.
