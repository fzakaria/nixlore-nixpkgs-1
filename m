From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.starlink-grpc-core: init at 1.1.2
Date: Sun, 06 Jul 2025 20:51:17 +0000
Message-ID: <422982.rc2188598071@nixpkgs.nixlore.dev>
In-Reply-To: <422982.patch.0e80b47e2f65@nixpkgs.nixlore.dev>
References: <422982@nixpkgs.nixlore.dev> <422982.patch.0e80b47e2f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422982#discussion_r2188598071
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yagrc/default.nix b/pkgs/development/python-modules/yagrc/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "sparky8512";
> +    repo = "yagrc";
> +    rev = "refs/tags/v${version}";

```suggestion
    tag = "v${version}";
```
