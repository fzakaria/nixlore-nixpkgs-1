From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {gama-tui,gocovsh,golds,pkgsite,tcount}: init
Date: Fri, 06 Dec 2024 14:34:06 +0000
Message-ID: <358316.rc1873435485@nixpkgs.nixlore.dev>
In-Reply-To: <358316.patch.e0431c7d4f74@nixpkgs.nixlore.dev>
References: <358316@nixpkgs.nixlore.dev> <358316.patch.e0431c7d4f74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358316#discussion_r1873435485
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tc/tcount/package.nix b/pkgs/by-name/tc/tcount/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
> +
> +  meta = {
> +    description = "Count your code by tokens and patterns in the syntax tree. A tokei/scc/cloc alternative";
> +    homepage = "https://github.com/rrethy/tcount";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

```suggestion
```
that is the default already
