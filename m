From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] deej: init at 0.9.10
Date: Sat, 04 Jan 2025 16:53:43 +0000
Message-ID: <298188.rc1903125259@nixpkgs.nixlore.dev>
In-Reply-To: <298188.patch.eabf4dfe2d4a@nixpkgs.nixlore.dev>
References: <298188@nixpkgs.nixlore.dev> <298188.patch.eabf4dfe2d4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298188#discussion_r1903125259
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deej/package.nix b/pkgs/by-name/de/deej/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  pname = "deej";
> +  version = "0.9.10";
> +  rev = "7567f83f2773e40cb950101d0784c96b1e566509";
> +
> +  src = fetchFromGitHub {
> +    owner = "omriharel";
> +    repo = "deej";
> +    rev = "v${version}";

Likely a tag, so:

```suggestion
    tag = "v${version}";
```
