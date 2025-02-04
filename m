From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plakar: init at 0.4.23-alpha
Date: Tue, 04 Feb 2025 16:52:50 +0000
Message-ID: <379376.rc1941548464@nixpkgs.nixlore.dev>
In-Reply-To: <379376.patch.b8e70bc94338@nixpkgs.nixlore.dev>
References: <379376@nixpkgs.nixlore.dev> <379376.patch.b8e70bc94338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379376#discussion_r1941548464
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plakar/package.nix b/pkgs/by-name/pl/plakar/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    hash = "sha256-sAhBKIpPQL4n948ttICTUgvF7QbqqjYh+EdilEfu9XI=";
> +  };
> +
> +  vendorHash = "sha256-AqhkX//8c7cc5LBBc4sjMFWPPKMjS7voM/X0lxlnHLU=";
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/PlakarKorp/plakar";
> +    description = "plakar is a backup solution";

The description shouldn't start with the package name. Taking some inspiration from the website:

```suggestion
    description = "effortless, distributed backup solution";
```
