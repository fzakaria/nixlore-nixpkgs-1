From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: write improved documentation for nixosOptionsDoc
Date: Thu, 14 Mar 2024 23:30:30 +0000
Message-ID: <295279.rc1525598236@nixpkgs.nixlore.dev>
In-Reply-To: <295279.rc1525156901@nixpkgs.nixlore.dev>
References: <295279@nixpkgs.nixlore.dev> <295279.rc1525156901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295279#discussion_r1525598236
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -1,20 +1,109 @@
> [...]
> +  default
> +  example
> +  relatedPackages
> +  ```
> +
> +  ## optionsDocBook
> +
> +  deprecated since 23.11 and will be removed in 24.05.

@pennae If you make a PR for that I'll review it :)
