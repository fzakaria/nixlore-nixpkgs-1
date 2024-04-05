From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makima: init at 0.4.3
Date: Fri, 05 Apr 2024 03:15:19 +0000
Message-ID: <297604.rc1552732118@nixpkgs.nixlore.dev>
In-Reply-To: <297604.patch.ab99d42c25da@nixpkgs.nixlore.dev>
References: <297604@nixpkgs.nixlore.dev> <297604.patch.ab99d42c25da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297604#discussion_r1552732118
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/makima/package.nix b/pkgs/by-name/ma/makima/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  cargoHash = "sha256-CWqKV9MKnUSo9d5insrS1san7EtQvB3h5nY05ey5ZvQ=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ udev ];
> +
> +  meta = with lib; {
> +    description = "Linux daemon to remap and create macros for keyboards, mice and controllers ";

```suggestion
    description = "Linux daemon to remap and create macros for keyboards, mice and controllers";
```
