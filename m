From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeshow: init at 1.2.1
Date: Wed, 07 Aug 2024 09:26:07 +0000
Message-ID: <332658.rc1706686124@nixpkgs.nixlore.dev>
In-Reply-To: <332658.rc1705290919@nixpkgs.nixlore.dev>
References: <332658@nixpkgs.nixlore.dev> <332658.rc1705290919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332658#discussion_r1706686124
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freeshow/package.nix b/pkgs/by-name/fr/freeshow/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +          hash = "sha256-RBI8IkxY6Xd36vCVDJy9sqpEisB/48hwQo+mg5XTCOs=";
> +        };
> +      }
> +      .${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");
> +
> +  appimageContents = appimageTools.extract { inherit pname version src; };
> +
> +  meta = {

there's no enforced ordering in nixpkgs @SigmaSquadron
