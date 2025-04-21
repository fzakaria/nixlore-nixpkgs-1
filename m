From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] kraken2: init at 2.1.5
Date: Mon, 21 Apr 2025 07:41:39 +0000
Message-ID: <400460.rc2052085300@nixpkgs.nixlore.dev>
In-Reply-To: <400460.r2780746207@nixpkgs.nixlore.dev>
References: <400460@nixpkgs.nixlore.dev> <400460.r2780746207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400460#discussion_r2052085300
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kraken2/package.nix b/pkgs/by-name/kr/kraken2/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pname = "kraken2";
> +  version = "2.1.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "DerrickWood";
> +    repo = pname;
> +    rev = "v2.14"; # typo of current kraken2 build. version of source and software are different.
> +    sha256 = "sha256-PneYibG7/u1M32f1irvBwUWyrE4gBL3evVCSj94YGQM=";

```suggestion
    hash = "sha256-PneYibG7/u1M32f1irvBwUWyrE4gBL3evVCSj94YGQM=";
```
Ah yes, just use `hash` everywhere
