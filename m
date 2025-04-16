From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plutovg: init at 1.0.0
Date: Wed, 16 Apr 2025 13:10:43 +0000
Message-ID: <398966.rc2046901692@nixpkgs.nixlore.dev>
In-Reply-To: <398966@nixpkgs.nixlore.dev>
References: <398966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398966#discussion_r2046901692
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/plutovg/default.nix b/pkgs/development/libraries/plutovg/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/sammycage/plutovg/";
> +    description = " Tiny 2D vector graphics library in C ";

```suggestion
    description = "Tiny 2D vector graphics library in C";
```
