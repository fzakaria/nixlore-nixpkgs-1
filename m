From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotemplate: 3.9.2 -> 3.10.1
Date: Mon, 18 Nov 2024 17:38:07 +0000
Message-ID: <356248.rc1847001811@nixpkgs.nixlore.dev>
In-Reply-To: <356248.patch.dd47611368ab@nixpkgs.nixlore.dev>
References: <356248@nixpkgs.nixlore.dev> <356248.patch.dd47611368ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356248#discussion_r1847001811
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gotemplate/package.nix b/pkgs/by-name/go/gotemplate/package.nix
> @@ -2,16 +2,16 @@
> [...]
>  buildGo123Module rec {
>    pname = "gotemplate";
> -  version = "3.9.2";
> +  version = "3.10.1";
>  
>    src = fetchFromGitHub {
>      owner = "coveooss";
>      repo = pname;

```suggestion
    repo = "gotemplate";
```
