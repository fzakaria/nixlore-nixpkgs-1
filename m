From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-your-shell: Add generate-config script
Date: Tue, 18 Feb 2025 20:12:32 +0000
Message-ID: <383164.rc1960527991@nixpkgs.nixlore.dev>
In-Reply-To: <383164.patch.7f2af7e2a61f@nixpkgs.nixlore.dev>
References: <383164@nixpkgs.nixlore.dev> <383164.patch.7f2af7e2a61f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383164#discussion_r1960527991
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-your-shell/package.nix b/pkgs/by-name/ni/nix-your-shell/package.nix
> @@ -2,30 +2,45 @@
> [...]
> +      description = "`nix` and `nix-shell` wrapper for shells other than `bash`";
> +      homepage = "https://github.com/MercuryTechnologies/nix-your-shell";
> +      changelog = "https://github.com/MercuryTechnologies/nix-your-shell/releases/tags/v${version}";
> +      license = [ lib.licenses.mit ];
> +      maintainers = with lib.maintainers; [ _9999years ];
> +    };
> +
> +    passthru = {

Optional: Usually `passthru` attribute is added just before `meta`.
