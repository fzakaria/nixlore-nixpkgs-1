From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] art: init at 1.22.1
Date: Sun, 07 Jul 2024 07:55:13 +0000
Message-ID: <325162.rc1667632132@nixpkgs.nixlore.dev>
In-Reply-To: <325162.patch.804de78a0a10@nixpkgs.nixlore.dev>
References: <325162@nixpkgs.nixlore.dev> <325162.patch.804de78a0a10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325162#discussion_r1667632132
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/art/package.nix b/pkgs/by-name/ar/art/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    "-std=c++11"
> +    "-Wno-deprecated-declarations"
> +    "-Wno-unused-result"
> +  ];
> +  env.CXXFLAGS = "-include cstdint"; # needed at least with gcc13 on aarch64-linux
> +
> +  meta = with lib; {
> +    description = "A raw converter based on RawTherapee";

```suggestion
    description = "Raw converter based on RawTherapee";
```
