From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-extension-manager: fix black screen via upstream patch
Date: Sat, 07 Dec 2024 12:30:22 +0000
Message-ID: <358236.rc1874409150@nixpkgs.nixlore.dev>
In-Reply-To: <358236.patch.de04063b023a@nixpkgs.nixlore.dev>
References: <358236@nixpkgs.nixlore.dev> <358236.patch.de04063b023a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358236#discussion_r1874409150
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-extension-manager/package.nix b/pkgs/by-name/gn/gnome-extension-manager/package.nix
> @@ -54,6 +55,13 @@ stdenv.mkDerivation rec {
>      text-engine
>    ];
>  
> +  patches = [

```suggestion
  patches = [
    # fix black window when opened, remove in next release
```
