From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hareThirdParty.hare-toml: init at 0.1.0
Date: Sat, 16 Dec 2023 16:18:21 +0000
Message-ID: <271761.rc1428852001@nixpkgs.nixlore.dev>
In-Reply-To: <271761.patch.a7e7a9ae1662@nixpkgs.nixlore.dev>
References: <271761@nixpkgs.nixlore.dev> <271761.patch.a7e7a9ae1662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271761#discussion_r1428852001
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/hare-third-party.nix b/pkgs/top-level/hare-third-party.nix
> @@ -5,7 +5,8 @@ let
>    inherit (self) callPackage;
>  in
>  {
> -
> +  ### H ###

```suggestion
```
we don't need to do this 😅
