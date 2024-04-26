From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] darwin.libiconv: 50 -> 99 and move to pkgs/by-name
Date: Fri, 26 Apr 2024 18:53:54 +0000
Message-ID: <301354.rc1581416951@nixpkgs.nixlore.dev>
In-Reply-To: <301354.patch.0b0685ab4be2@nixpkgs.nixlore.dev>
References: <301354@nixpkgs.nixlore.dev> <301354.patch.0b0685ab4be2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301354#discussion_r1581416951
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atf/package.nix b/pkgs/by-name/at/atf/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +      url = "https://github.com/freebsd/atf/commit/fb22f3837bcfdce5ce8b3c0e18af131bb6902a02.patch";
> +      hash = "sha256-p4L3sxSYfMSzwKrUDlEZpoJydbaK3Hcbvn90KlPHkic=";
> +    })
> +  ];
> +
> +  postPatch =
> +    lib.optionalString finalAttrs.doInstallCheck ''
> +      # https://github.com/freebsd/atf/issues/61

Not very important but this applies to the next three substitutes?
The issue isn't very clear to me either. Is c_helpers an included binary that's not building properly?
