From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Mon, 22 Jul 2024 09:22:16 +0000
Message-ID: <324693.rc1686246491@nixpkgs.nixlore.dev>
In-Reply-To: <324693.patch.1fc79d2643d0@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev> <324693.patch.1fc79d2643d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#discussion_r1686246491
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/patches.nix b/pkgs/applications/virtualization/xen/patches.nix
> @@ -0,0 +1,114 @@
> [...]
> +      tag = "4.17.4-5";
> +      hash = "sha256-mQUp2w9lUb7KDq5MuPQjs6y7iuMDeXoZjDjlXfa5z44=";
> +    })
> +  ];
> +
> +  # Xen Security Advisory #458: (4.16 - 4.19-rc3)
> +  "XSA_458" = xsaPatch {
> +    id = "458";

I spent the last _seven hours_ of my day writing function after function to produce a `longDescription` that includes the click-able URL. When this PR is merged, there'll be no need for users to visit `patches.nix;` they can just view all of the XSA patches from the search.nixos.org interface.

I'm not adding any more comments to `xsaPatch`es.
