From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 21:37:44 +0000
Message-ID: <346043.rc1786871259@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786160629@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786160629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786871259
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/propagate-inputs.nix b/pkgs/by-name/ap/apple-sdk/common/propagate-inputs.nix
> @@ -0,0 +1,73 @@
> [...]
> +      inherit (cups.meta)
> +        homepage
> +        description
> +        license
> +        maintainers
> +        platforms
> +        ;
> +    };

Yes. `meta.position` refers to the original cups derivation not this one.
