From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] league-mono: init at 2.300
Date: Fri, 20 Jun 2025 14:33:08 +0000
Message-ID: <417865.rc2159126770@nixpkgs.nixlore.dev>
In-Reply-To: <417865.rc2154863733@nixpkgs.nixlore.dev>
References: <417865@nixpkgs.nixlore.dev> <417865.rc2154863733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417865#discussion_r2159126770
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

Or what about these `outputs`? Are these all handled specially?

https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ki/kitty/package.nix#L131-L133
