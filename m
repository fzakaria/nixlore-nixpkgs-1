From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navicat-premium: init at 17.1.6
Date: Sun, 27 Oct 2024 15:35:05 +0000
Message-ID: <344796.rc1818125802@nixpkgs.nixlore.dev>
In-Reply-To: <344796.patch.a489be62149d@nixpkgs.nixlore.dev>
References: <344796@nixpkgs.nixlore.dev> <344796.patch.a489be62149d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344796#discussion_r1818125802
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navicat-premium/package.nix b/pkgs/by-name/na/navicat-premium/package.nix
> @@ -0,0 +1,142 @@
> [...]
> +assert lib.isBool isLite;
> +let
> +  pname = if isLite then "navicat-premium-lite" else "navicat-premium";
> +  version = "17.1.1";
> +  srcHashes = {
> +    en = {
> +      lite = "sha256-etKXXttd+bSQTyOyzbDx1mXhBH6xqQ1e+aqZIGgKcHs=";
> +      full = "sha256-A+JSvzt2E/zq5rajjmRlNFkxUGyu33fAkkBYkTMHcYM=";

```suggestion
      full = "sha256-ndMzGzHQ8MBt/bPRZWmP/aRo5ALGkZftYjcRirL26bM=";
```
Think you may need to use a wayback URL here.
