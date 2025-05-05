From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fzf-tab-completion: init at 0-unstable-2026-01-31
Date: Mon, 05 May 2025 04:43:57 +0000
Message-ID: <403580.rc2072836875@nixpkgs.nixlore.dev>
In-Reply-To: <403580.patch.fe0a474d93fd@nixpkgs.nixlore.dev>
References: <403580@nixpkgs.nixlore.dev> <403580.patch.fe0a474d93fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403580#discussion_r2072836875
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rl/rl_custom_function/package.nix b/pkgs/by-name/rl/rl_custom_function/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = " Inject custom functions into readline";
> +    homepage = "https://github.com/${owner}/rl_custom_function";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = [ lib.maintainers.bmrips ];
> +    platforms = lib.platforms.all;

[readme](https://github.com/lincheney/fzf-tab-completion#readline) says rl_custom_function

> is only supported on Linux
