From: "bmrips" <bmrips@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fzf-tab-completion: init at 0-unstable-2026-01-31
Date: Mon, 05 May 2025 04:59:02 +0000
Message-ID: <403580.rc2072843545@nixpkgs.nixlore.dev>
In-Reply-To: <403580.rc2072836623@nixpkgs.nixlore.dev>
References: <403580@nixpkgs.nixlore.dev> <403580.rc2072836623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403580#discussion_r2072843545
X-GitHub-Login: bmrips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fz/fzf-tab-completion/package.nix b/pkgs/by-name/fz/fzf-tab-completion/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Tab completion using fzf";
> +    homepage = "https://github.com/lincheney/fzf-tab-completion";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = [ lib.maintainers.bmrips ];
> +    platforms = lib.platforms.all;

Good point, I actually do not have a macos machine.
