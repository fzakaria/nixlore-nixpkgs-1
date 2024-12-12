From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cross-seed: init at 6.8.4
Date: Thu, 12 Dec 2024 22:02:03 +0000
Message-ID: <329243.rc1882948375@nixpkgs.nixlore.dev>
In-Reply-To: <329243.patch.299747728093@nixpkgs.nixlore.dev>
References: <329243@nixpkgs.nixlore.dev> <329243.patch.299747728093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329243#discussion_r1882948375
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cross-seed/package.nix b/pkgs/by-name/cr/cross-seed/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +buildNpmPackage rec {
> +  pname = "cross-seed";
> +  version = "6.0.0-43";
> +
> +  src = fetchFromGitHub {
> +    owner = "cross-seed";
> +    repo = "cross-seed";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```

Might be a matter of preference though
