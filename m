From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] contracts: init
Date: Fri, 24 Apr 2026 20:43:06 +0000
Message-ID: <506343.rc3140194675@nixpkgs.nixlore.dev>
In-Reply-To: <506343.patch.64e730792d7d@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev> <506343.patch.64e730792d7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343#discussion_r3140194675
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260424204306.7RWFnFXYWoJi9Mpa-WWjU8VXnKpZBs6MdgVwVFwEm7o@z>

> diff --git a/nixos/tests/contracts/chaining.nix b/nixos/tests/contracts/chaining.nix
> @@ -0,0 +1,141 @@
> [...]
> +            group = "root";
> +          };
> +        };
> +
> +        # Set up credential content for the hardcoded-secret provider.
> +        testing.hardcoded-secret.fileSecrets.pgProvider.credential.content = "s3cret-db-password";
> +
> +        # Default providers.

What does this do? up there I have to wire providers and consumers. what does a default do here?
