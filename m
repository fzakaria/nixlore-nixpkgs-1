From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devhub: init at 0.120.0
Date: Sun, 07 Jul 2024 15:18:18 +0000
Message-ID: <324499.rc1667714456@nixpkgs.nixlore.dev>
In-Reply-To: <324499.patch.9ae5c4310534@nixpkgs.nixlore.dev>
References: <324499@nixpkgs.nixlore.dev> <324499.patch.9ae5c4310534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324499#discussion_r1667714456
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devhub/package.nix b/pkgs/by-name/de/devhub/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    x86_64-linux = {
> +      url = "https://github.com/devhubapp/devhub/releases/download/v${version}/DevHub-${version}.AppImage";
> +      hash = "sha256-KGIEM8+dNhUeIXhu1nuo78XA+EUXvLrYeaMHk+VY0sY=";
> +    };
> +  }.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");
> +
> +  meta = {
> +    homepage = "https://devhubapp.com/";

```suggestion
    homepage = "https://devhubapp.com/";
    changelog = "https://github.com/devhubapp/devhub/releases/tag/v${version}";
```
