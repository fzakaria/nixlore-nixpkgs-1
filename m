From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.starlink-grpc-core: init at 1.1.2
Date: Sun, 06 Jul 2025 20:49:39 +0000
Message-ID: <422982.rc2188595904@nixpkgs.nixlore.dev>
In-Reply-To: <422982.patch.3dc6001f94fc@nixpkgs.nixlore.dev>
References: <422982@nixpkgs.nixlore.dev> <422982.patch.3dc6001f94fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422982#discussion_r2188595904
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/starlink-grpc-core/default.nix b/pkgs/development/python-modules/starlink-grpc-core/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "sparky8512";
> +    repo = "starlink-grpc-tools";
> +    rev = "refs/tags/v${version}";

```suggestion
    tag = "v${version}";
```
