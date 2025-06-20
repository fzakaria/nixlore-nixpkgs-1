From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprpanel: init at 0-unstable-2025-06-20
Date: Fri, 20 Jun 2025 10:28:12 +0000
Message-ID: <379994.rc2158618526@nixpkgs.nixlore.dev>
In-Reply-To: <379994.rc2138633631@nixpkgs.nixlore.dev>
References: <379994@nixpkgs.nixlore.dev> <379994.rc2138633631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379994#discussion_r2158618526
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprpanel/package.nix b/pkgs/by-name/hy/hyprpanel/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +    owner = "Jas-SinghFSU";
> +    repo = "HyprPanel";
> +    rev = "05cd1f5ade3f6eeb674301df7f78fb02ce280c35";
> +    hash = "sha256-/67J0XSAeqdaC5TCvpdlJ77fygd/qwoP4pBon4+gMiI=";
> +  };
> +
> +  patches = [
> +    # please merge https://github.com/NixOS/nixpkgs/pull/374302

Done
