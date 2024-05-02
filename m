From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.unstable: build from master, re-init at 2.22.0.pre20240321_6fd2f42c
Date: Thu, 02 May 2024 05:34:02 +0000
Message-ID: <305951.rc1587083582@nixpkgs.nixlore.dev>
In-Reply-To: <305951.patch.4ccf49b1127a@nixpkgs.nixlore.dev>
References: <305951@nixpkgs.nixlore.dev> <305951.patch.4ccf49b1127a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305951#discussion_r1587083582
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -179,6 +179,19 @@ in lib.makeExtensible (self: ({
> [...]
> +      owner = "NixOS";
> +      repo = "nix";
> +      rev = "2f678331d59451dd6f1d9512cb6d92e4ecb9750f";
> +      hash = "sha256-4AwaLB/gTRgvZG4FmFY6OY52yeLAnj0a6rtJCz7TRXA=";
> +    };
> +  };
> +
> +  latest = self.nix_2_21;

Unstable was at nix_2_22.

https://github.com/NixOS/nixpkgs/pull/308434
