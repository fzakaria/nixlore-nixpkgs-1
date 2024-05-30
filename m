From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlinhibit: init
Date: Thu, 30 May 2024 04:01:41 +0000
Message-ID: <315728.rc1619828425@nixpkgs.nixlore.dev>
In-Reply-To: <315728.patch.8b9bc5beff4a@nixpkgs.nixlore.dev>
References: <315728@nixpkgs.nixlore.dev> <315728.patch.8b9bc5beff4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315728#discussion_r1619828425
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wlinhibit/package.nix b/pkgs/by-name/wl/wlinhibit/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    hash = "sha256-YQHJ9sLHSV8GJP7IpRzmtDbeB86y/a48mLcYy4iDciw=";
> +  };
> +
> +
> +  buildInputs = [
> +    meson
> +    ninja
> +    pkg-config

These belong in nativeBuildInputs. Please set `strictDeps = true;` to catch this kind of mistake.
