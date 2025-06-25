From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] plover: unbork and move to by-name
Date: Wed, 25 Jun 2025 14:18:16 +0000
Message-ID: <419593.rc2166844866@nixpkgs.nixlore.dev>
In-Reply-To: <419593.r2958376920@nixpkgs.nixlore.dev>
References: <419593@nixpkgs.nixlore.dev> <419593.r2958376920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419593#discussion_r2166844866
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plover/package.nix b/pkgs/by-name/pl/plover/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +  version = "4.0.2";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "openstenoproject";
> +    repo = "plover";
> +    tag = "v${version}";
> +    sha256 = "sha256-VpQT25bl8yPG4J9IwLkhSkBt31Y8BgPJdwa88WlreA8=";

nit

```suggestion
    hash = "sha256-VpQT25bl8yPG4J9IwLkhSkBt31Y8BgPJdwa88WlreA8=";
```
