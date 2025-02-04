From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plakar: init at 0.4.23-alpha
Date: Tue, 04 Feb 2025 19:04:09 +0000
Message-ID: <379376.rc1941747897@nixpkgs.nixlore.dev>
In-Reply-To: <379376.patch.b8e70bc94338@nixpkgs.nixlore.dev>
References: <379376@nixpkgs.nixlore.dev> <379376.patch.b8e70bc94338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379376#discussion_r1941747897
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plakar/package.nix b/pkgs/by-name/pl/plakar/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-sAhBKIpPQL4n948ttICTUgvF7QbqqjYh+EdilEfu9XI=";
> +  };
> +
> +  vendorHash = "sha256-AqhkX//8c7cc5LBBc4sjMFWPPKMjS7voM/X0lxlnHLU=";
> +
> +  meta = {
> +    homepage = "https://plakar.io";

```suggestion
    homepage = "https://plakar.io";
    changelog = "https://github.com/PlakarKorp/plakar/releases/tag/v${version}";
```
