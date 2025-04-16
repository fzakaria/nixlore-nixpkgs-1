From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] font-{alias,util}, gccmakedep, libp{ciacces,threadstub}s: refactor and migrate to pkgs/by-name from xorg namespace
Date: Wed, 16 Apr 2025 19:04:37 +0000
Message-ID: <369520.rc2047575526@nixpkgs.nixlore.dev>
In-Reply-To: <369520.rc2039033264@nixpkgs.nixlore.dev>
References: <369520@nixpkgs.nixlore.dev> <369520.rc2039033264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369520#discussion_r2047575526
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libpciaccess/package.nix b/pkgs/by-name/li/libpciaccess/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    hash = "sha256-SvQ0RLOK21VF0O0cLORtlgjMR7McI4f8UYFlZ2Wm+nY=";
> +  };
> +
> +  # not sure if needed
> +  hardeningDisable = [
> +    "bindnow"
> +    "relro"
> +  ];

Its even older comes from 27b9f5d65ee452c9a1a49a2e245b2a45ee1d65ab which says that thoes break the module system at runtime.
