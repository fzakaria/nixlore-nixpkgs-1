From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdePackages.koi: Fix changing theme and icons
Date: Thu, 26 Sep 2024 20:31:42 +0000
Message-ID: <344580.rc1777700387@nixpkgs.nixlore.dev>
In-Reply-To: <344580.patch.ae94af3add8f@nixpkgs.nixlore.dev>
References: <344580@nixpkgs.nixlore.dev> <344580.patch.ae94af3add8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344580#discussion_r1777700387
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/third-party/koi/default.nix b/pkgs/kde/third-party/koi/default.nix
> @@ -19,8 +20,18 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-dhpuKIY/Xi62hzJlnVCIOF0k6uoQ3zH129fLq/r+Kmg";
>    };
>  
> +  patches = [
> +    ./patches/0001-plasmastyle.cpp-Use-relative-path.patch
> +    ./patches/0002-icons.cpp-Use-configurable-libexec-path.patch

```suggestion
    ./0001-plasmastyle.cpp-Use-relative-path.patch
    ./0002-icons.cpp-Use-configurable-libexec-path.patch
```
