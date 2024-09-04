From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] melodeon: init at 0.4.1
Date: Wed, 04 Sep 2024 02:54:56 +0000
Message-ID: <337782.rc1742919479@nixpkgs.nixlore.dev>
In-Reply-To: <337782.patch.3cee65f2f0fc@nixpkgs.nixlore.dev>
References: <337782@nixpkgs.nixlore.dev> <337782.patch.3cee65f2f0fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337782#discussion_r1742919479
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/melodeon/package.nix b/pkgs/by-name/me/melodeon/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    cmake
> +    gcc
> +    qt6.wrapQtAppsHook
> +  ];
> +
> +  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
