From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpkedit: init at 4.4.2
Date: Thu, 27 Mar 2025 00:27:38 +0000
Message-ID: <391455.rc2015170260@nixpkgs.nixlore.dev>
In-Reply-To: <391455.patch.2b582a07cc92@nixpkgs.nixlore.dev>
References: <391455@nixpkgs.nixlore.dev> <391455.patch.2b582a07cc92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391455#discussion_r2015170260
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -22633,6 +22633,13 @@
> [...]
>    };
> +  srp = {
> +    name = "Seraphim Pardee";
> +    matrix = "@xsrp:matrix.org";
> +    email = "me@srp.life";
> +    github = "SeraphimRP";
> +    githubId = 8297347;
> +  };

This should be put in a dedicated commit:
`maintainers: add srp`.
