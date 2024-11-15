From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autosubst2: init at 0-unstable-2022-07-04
Date: Fri, 15 Nov 2024 06:48:49 +0000
Message-ID: <355211.rc1843265817@nixpkgs.nixlore.dev>
In-Reply-To: <355211.rc1841923088@nixpkgs.nixlore.dev>
References: <355211@nixpkgs.nixlore.dev> <355211.rc1841923088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355211#discussion_r1843265817
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autosubst2/package.nix b/pkgs/by-name/au/autosubst2/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +  doCheck = false;
> +
> +  homepage = "https://github.com/uds-psl/autosubst2";
> +  description = "Tool for generating de Bruijn boilerplate Coq code to handle substitutions in languages with binders";
> +  maintainers = with lib.maintainers; [ chen ];
> +  license = lib.licenses.bsd3;
> +  mainProgram = "as2-exe";

Ewwwwww... why does it do that!? Anyway, disregard then :+1:
