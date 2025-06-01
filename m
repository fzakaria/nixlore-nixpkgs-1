From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tldx: init at 1.2.6
Date: Sun, 01 Jun 2025 18:58:15 +0000
Message-ID: <412998.rc2119448474@nixpkgs.nixlore.dev>
In-Reply-To: <412998.patch.df69de18617a@nixpkgs.nixlore.dev>
References: <412998@nixpkgs.nixlore.dev> <412998.patch.df69de18617a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412998#discussion_r2119448474
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tldx/package.nix b/pkgs/by-name/tl/tldx/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "tldx";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "brandonyoungdev";
> +    repo = pname;
> +    tag = "v${finalAttrs.version}";
> +    sha256 = "sha256-MEFj8GaHXoDo2rAP+tOnisgLSZDqleh4pzX7M4CZBUk=";

Use hash for compatibility with other hash formats

```suggestion
    hash = "sha256-MEFj8GaHXoDo2rAP+tOnisgLSZDqleh4pzX7M4CZBUk=";
```
