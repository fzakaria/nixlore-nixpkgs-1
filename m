From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] font-{alias,util}, gccmakedep, libp{ciacces,threadstub}s: refactor and migrate to pkgs/by-name from xorg namespace
Date: Wed, 16 Apr 2025 19:26:00 +0000
Message-ID: <369520.rc2047610219@nixpkgs.nixlore.dev>
In-Reply-To: <369520.rc2039033264@nixpkgs.nixlore.dev>
References: <369520@nixpkgs.nixlore.dev> <369520.rc2039033264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369520#discussion_r2047610219
X-GitHub-Login: quantenzitrone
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

oh, i didn't see that
that is even longer ago

@globin can you contribute anything?
Do you remember in which way it broke the module system?
Or do you have any idea on how to find out which packages still need that?
