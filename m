From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutagen: 0.17.1 -> 0.17.6
Date: Fri, 25 Oct 2024 13:15:09 +0000
Message-ID: <349290.rc1816665875@nixpkgs.nixlore.dev>
In-Reply-To: <349290.patch.cf76bfffda84@nixpkgs.nixlore.dev>
References: <349290@nixpkgs.nixlore.dev> <349290.patch.cf76bfffda84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349290#discussion_r1816665875
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mutagen/default.nix b/pkgs/tools/misc/mutagen/default.nix
> @@ -2,16 +2,16 @@
>  
>  buildGoModule rec {
>    pname = "mutagen";
> -  version = "0.17.1";
> +  version = "0.17.6";

```suggestion
  version = "0.18.0";
```
