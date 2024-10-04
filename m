From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: 5.2.3 -> 5.2.6
Date: Fri, 04 Oct 2024 17:08:18 +0000
Message-ID: <346421.rc1788021627@nixpkgs.nixlore.dev>
In-Reply-To: <346421.patch.79dbce6dfd73@nixpkgs.nixlore.dev>
References: <346421@nixpkgs.nixlore.dev> <346421.patch.79dbce6dfd73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346421#discussion_r1788021627
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/krita/default.nix b/pkgs/applications/graphics/krita/default.nix
> @@ -1,7 +1,7 @@
>  { callPackage, ... }:
>  
>  callPackage ./generic.nix {
> -  version = "5.2.3";
> +  version = "5.2.6";
>    kde-channel = "stable";
> -  hash = "sha256-RmpG7bk8PjetZSB8+WAjSJCnJ0Tg9E8shV3kx9iCXMA=";
> +  sha256 = "SNcShVT99LTpLFSuMbUq95IfR6jabOyqBnRKu/yC1fs=";

```suggestion
  hash = "sha256-SNcShVT99LTpLFSuMbUq95IfR6jabOyqBnRKu/yC1fs=";
```
