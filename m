From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grig: fix for hamlib-4.6.x
Date: Tue, 15 Apr 2025 13:58:31 +0000
Message-ID: <397963.rc2044623622@nixpkgs.nixlore.dev>
In-Reply-To: <397963.patch.c14ba6140fdc@nixpkgs.nixlore.dev>
References: <397963@nixpkgs.nixlore.dev> <397963.patch.c14ba6140fdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397963#discussion_r2044623622
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grig/package.nix b/pkgs/by-name/gr/grig/package.nix
> @@ -20,6 +20,8 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-OgIgHW9NMW/xSSti3naIR8AQWUtNSv5bYdOcObStBlM=";
>    };
>  
> +  patches = [ ./0001-Fix-grig-for-hamlib-4.6.x.patch ];

```suggestion
  patches = [
    # https://github.com/fillods/grig/issues/22
    ./0001-Fix-grig-for-hamlib-4.6.x.patch
  ];
```
