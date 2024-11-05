From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parlay: init at 0.6.0
Date: Tue, 05 Nov 2024 10:13:21 +0000
Message-ID: <324684.rc1829084068@nixpkgs.nixlore.dev>
In-Reply-To: <324684.rc1827050702@nixpkgs.nixlore.dev>
References: <324684@nixpkgs.nixlore.dev> <324684.rc1827050702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324684#discussion_r1829084068
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parlay/package.nix b/pkgs/by-name/pa/parlay/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-Eo5MgdISiwbaJFg5XHAwe5x3D8GmgzswYmcUG4gvaQk=";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Enriches SBOMs with data from third party services ";

Hi! Thanks for the suggestion! I've committed the change and squashed it. You're attributed as co-author.
