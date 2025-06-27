From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] triforce-lv2: refactor package; add myself as maintainer
Date: Fri, 27 Jun 2025 16:43:36 +0000
Message-ID: <419729.rc2172437579@nixpkgs.nixlore.dev>
In-Reply-To: <419729.rc2170773375@nixpkgs.nixlore.dev>
References: <419729@nixpkgs.nixlore.dev> <419729.rc2170773375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419729#discussion_r2172437579
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/triforce-lv2/package.nix b/pkgs/by-name/tr/triforce-lv2/package.nix
> @@ -2,35 +2,59 @@
> [...]
> +      - MacBook Air 15" (M2)
> +    '';
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = with lib.maintainers; [
> +      normalcea
> +      yuka
> +    ];
> +    platforms = lib.platforms.linux;

Change applied.
