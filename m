From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marmite: init at 0.2.3
Date: Wed, 25 Dec 2024 03:29:37 +0000
Message-ID: <367961.rc1897074354@nixpkgs.nixlore.dev>
In-Reply-To: <367961.patch.dff0210660e4@nixpkgs.nixlore.dev>
References: <367961@nixpkgs.nixlore.dev> <367961.patch.dff0210660e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367961#discussion_r1897074354
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marmite/package.nix b/pkgs/by-name/ma/marmite/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "marmite";
> +  version = "0.2.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "rochacbruno";
> +    repo = "marmite";
> +    rev = version;

```suggestion
    tag = version;
```
