From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Mon, 05 Feb 2024 17:36:11 +0000
Message-ID: <286522.rc1478628604@nixpkgs.nixlore.dev>
In-Reply-To: <286522.patch.ce77225e21f9@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.patch.ce77225e21f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1478628604
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/lib/mk-kde-derivation.nix b/pkgs/kde/lib/mk-kde-derivation.nix
> @@ -0,0 +1,121 @@
> [...]
> +        spdxId = "FSFULLR";
> +        fullName = "FSF Unlimited License (with License Retention)";
> +      };
> +
> +      "W3C-20150513" = {
> +        spdxId = "W3C-20150513";
> +        fullName = "W3C Software Notice and Document License (2015-05-13)";
> +      };

We should probably move them to lib.licesnses.
