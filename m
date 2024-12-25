From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] tabby-terminal: init at 1.0.223
Date: Wed, 25 Dec 2024 02:50:57 +0000
Message-ID: <368048.rc1897060554@nixpkgs.nixlore.dev>
In-Reply-To: <368048.r2522289846@nixpkgs.nixlore.dev>
References: <368048@nixpkgs.nixlore.dev> <368048.r2522289846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368048#discussion_r1897060554
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal/package.nix b/pkgs/by-name/ta/tabby-terminal/package.nix
> @@ -0,0 +1,215 @@
> [...]
> +  tabby = rec {
> +    pname = "tabby-terminal";
> +    version = "1.0.215";
> +
> +    src = fetchFromGitHub {
> +      owner = "Eugeny";
> +      repo = "tabby";
> +      rev = "v${version}";

```suggestion
      tag = "v${version}";
```
