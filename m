From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Tue, 26 Nov 2024 04:32:29 +0000
Message-ID: <347222.rc1857754717@nixpkgs.nixlore.dev>
In-Reply-To: <347222.patch.f946c505ed28@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev> <347222.patch.f946c505ed28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#discussion_r1857754717
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zen-browser-unwrapped/package.nix b/pkgs/by-name/ze/zen-browser-unwrapped/package.nix
> @@ -0,0 +1,436 @@
> [...]
> +      matthewpi
> +      titaniumtown
> +    ];
> +    platforms = [
> +      "aarch64-linux"
> +      "x86_64-linux"
> +    ];
> +  };

Make this `platforms.firefox`.
