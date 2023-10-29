From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airlift: init at 0.3.0
Date: Sun, 29 Oct 2023 16:16:19 +0000
Message-ID: <264166.rc1375466960@nixpkgs.nixlore.dev>
In-Reply-To: <264166.r1702988700@nixpkgs.nixlore.dev>
References: <264166@nixpkgs.nixlore.dev> <264166.r1702988700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264166#discussion_r1375466960
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/airlift/default.nix b/pkgs/development/python-modules/airlift/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  format = "pyproject";
> +  version = "0.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "jl178";
> +    repo = "airlift";
> +    rev = "v${version}";
> +    sha256 = "ZQ+YCMXQBM5Gb5O1jDQfKBeS1WxFKrtSRelgj65+f9U=";

```suggestion
    hash = "sha256-xxx";
```
> Nixpkgs contributors are currently recommended to use hash.
https://nixos.org/manual/nixpkgs/unstable/#fetchurl
