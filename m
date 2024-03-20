From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: write improved documentation for nixosOptionsDoc
Date: Wed, 20 Mar 2024 07:08:52 +0000
Message-ID: <295279.rc1531591534@nixpkgs.nixlore.dev>
In-Reply-To: <295279.rc1531544714@nixpkgs.nixlore.dev>
References: <295279@nixpkgs.nixlore.dev> <295279.rc1531544714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295279#discussion_r1531591534
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -1,20 +1,106 @@
> [...]
> +  declarations
> +  description
> +  loc
> +  readOnly
> +  type
> +  default
> +  example
> +  relatedPackages

Removed this. I made sure the json example has all the fields that can ever exist.
