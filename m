From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taler-mdb: init at 1.0.0
Date: Thu, 01 May 2025 16:36:37 +0000
Message-ID: <403322.rc2070489466@nixpkgs.nixlore.dev>
In-Reply-To: <403322.patch.30eebcb427ed@nixpkgs.nixlore.dev>
References: <403322@nixpkgs.nixlore.dev> <403322.patch.30eebcb427ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403322#discussion_r2070489466
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taler-mdb/package.nix b/pkgs/by-name/ta/taler-mdb/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "taler-mdb";
> +  version = "0.14.1";
> +
> +  src = fetchgit {
> +    url = "https://git.taler.net/taler-mdb.git";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
