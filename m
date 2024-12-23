From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utpm: init at 0-unstable-2024-12-17
Date: Mon, 23 Dec 2024 09:07:36 +0000
Message-ID: <353341.rc1895500961@nixpkgs.nixlore.dev>
In-Reply-To: <353341.rc1895500477@nixpkgs.nixlore.dev>
References: <353341@nixpkgs.nixlore.dev> <353341.rc1895500477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353341#discussion_r1895500961
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/utpm/package.nix b/pkgs/by-name/ut/utpm/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +      "typst-project-0.1.0" = "sha256-Qys3F6Maq0HpC/50yyAZRpsOQ+ePzaz/TuHdfjtQRwY";
> +    };
> +  };
> +
> +  src = fetchFromGitHub {
> +    owner = "Thumuss";
> +    repo = pname;
> +    rev = version;

I would recommend to just use the latest commit and the 0-unstable-YYYY-MM-DD version scheme.
