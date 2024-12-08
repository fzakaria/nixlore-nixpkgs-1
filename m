From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangojuice: init at 0.7.8
Date: Sun, 08 Dec 2024 02:13:25 +0000
Message-ID: <354321.rc1874597694@nixpkgs.nixlore.dev>
In-Reply-To: <354321.patch.4b1cc9b5de39@nixpkgs.nixlore.dev>
References: <354321@nixpkgs.nixlore.dev> <354321.patch.4b1cc9b5de39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354321#discussion_r1874597694
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mangojuice/package.nix b/pkgs/by-name/ma/mangojuice/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    cmake
> +    vala
> +    pkg-config
> +    makeBinaryWrapper

```suggestion
    glib # For glib-complie-schemas
    meson
    ninja
    vala
    pkg-config
    makeBinaryWrapper
```
Doesn't seem we need CMake as we're using a shared vulkan-tools (unlike upstream)
