From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.kdl: init
Date: Mon, 30 Jun 2025 17:33:37 +0000
Message-ID: <412029.rc2175575589@nixpkgs.nixlore.dev>
In-Reply-To: <412029@nixpkgs.nixlore.dev>
References: <412029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412029#discussion_r2175575589
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/json2kdl/package.nix b/pkgs/by-name/js/json2kdl/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    description = "Program that converts JSON files to KDL";
> +    homepage = "https://github.com/AgathaSorceress/json2kdl";
> +    platforms = lib.platforms.all;
> +    maintainers = with lib.maintainers; [
> +      feathecutie
> +      kiara
> +    ];
> +  };

The meta section *must* list a license, also see the contribution guidelines: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#new-packages.

Also this seems fit for `meta.mainProgram`.
