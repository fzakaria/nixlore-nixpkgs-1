From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lv_img_conv: Remove
Date: Tue, 18 Jun 2024 11:10:22 +0000
Message-ID: <318809.rc1644272438@nixpkgs.nixlore.dev>
In-Reply-To: <318809.patch.f563ca29d25f@nixpkgs.nixlore.dev>
References: <318809@nixpkgs.nixlore.dev> <318809.patch.f563ca29d25f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318809#discussion_r1644272438
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/lv_img_conv/default.nix b/pkgs/development/tools/lv_img_conv/default.nix
> @@ -60,5 +60,6 @@ buildNpmPackage rec {
>      homepage = "https://github.com/lvgl/lv_img_conv";
>      license = licenses.mit;
>      maintainers = with maintainers; [ stargate01 ];
> +    broken = true;

```suggestion
    # Added 2024-06-18, https://github.com/NixOS/nixpkgs/issues/318122
    broken = true;
```
