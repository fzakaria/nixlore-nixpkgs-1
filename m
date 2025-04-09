From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] haskellPackages: fix some builds
Date: Wed, 09 Apr 2025 21:22:28 +0000
Message-ID: <397451.rc2036161582@nixpkgs.nixlore.dev>
In-Reply-To: <397451.rc2036066488@nixpkgs.nixlore.dev>
References: <397451@nixpkgs.nixlore.dev> <397451.rc2036066488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397451#discussion_r2036161582
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2969,6 +2969,9 @@ self: super:
>      }))
>  
>    ];
> +
> +  # jailbreak to allow hedgehog >= 1.5

(added dates and asserts already, as that was fairly easy)
