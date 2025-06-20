From: "mhemeryck" <mhemeryck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] structurizr-cli: init at 2025.05.28
Date: Fri, 20 Jun 2025 19:49:41 +0000
Message-ID: <417630.rc2159580268@nixpkgs.nixlore.dev>
In-Reply-To: <417630.rc2158407106@nixpkgs.nixlore.dev>
References: <417630@nixpkgs.nixlore.dev> <417630.rc2158407106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417630#discussion_r2159580268
X-GitHub-Login: mhemeryck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/structurizr-cli/package.nix b/pkgs/by-name/st/structurizr-cli/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    owner = "structurizr";
> +    repo = "cli";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-bypCW7fEfSzVQHhb7wzxQUkXnoDb8QHUsPCpHV7pW/w=";
> +  };
> +
> +  patches = [
> +    (fetchpatch2 {

I did update it with this diff link https://github.com/structurizr/cli/compare/v2025.05.28...1a11940d089a8d70d6e298660c6f5db638cc8d00.patch for now. I guess in principle it would also be possible to just list all of the individual commits and then code some map-like function on it. The fact that it's a diff link has the advantage though that it includes the full string of commits?

Was also wondering if this patch is still available if one of the commits gets rewritten. In principle, they should persist, even if the branch pointing to it is gone ...
