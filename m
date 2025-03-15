From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.manimgl: 1.7.2
Date: Sat, 15 Mar 2025 11:33:42 +0000
Message-ID: <389779.rc1996785895@nixpkgs.nixlore.dev>
In-Reply-To: <389779.rc1996085177@nixpkgs.nixlore.dev>
References: <389779@nixpkgs.nixlore.dev> <389779.rc1996085177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389779#discussion_r1996785895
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

Oh i got it. I just build the python package using your nixpkgs fork and it thinks its 1.7.1 too. They should have updated the setup.cfg before tagging the commit.
