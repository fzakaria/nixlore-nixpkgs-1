From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] league-mono: init at 2.300
Date: Wed, 18 Jun 2025 15:23:26 +0000
Message-ID: <417865.rc2154903105@nixpkgs.nixlore.dev>
In-Reply-To: <417865.rc2154863733@nixpkgs.nixlore.dev>
References: <417865@nixpkgs.nixlore.dev> <417865.rc2154863733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417865#discussion_r2154903105
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/league-mono/package.nix b/pkgs/by-name/le/league-mono/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    url = "https://github.com/theleagueof/league-mono/releases/download/${finalAttrs.version}/LeagueMono-${finalAttrs.version}.tar.xz";
> +    hash = "sha256-b945/ej5jVzq5enyiCmgdtqB7CcfxBGR7NJFWlydK0c=";
> +  };
> +
> +  outputs = [
> +    "out"
> +    "web"
> +    "variable"

“Storage is cheap” but it isn’t free. I use Nix + `home-manager` on my phone to manage fonts & I don’t have the space to just add tons of extra megabytes on the storage.

Likewise, while I _could_ reconvert with `fontforge` or `woff2_compress` (for TTFs only) for web, hinting can often get lost in translation & it would be a shame to not have the WOFF2 from the horse’s mouth.
