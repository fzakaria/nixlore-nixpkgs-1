From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxmlxx3: 3.0.1 -> 3.2.5
Date: Mon, 21 Apr 2025 10:25:38 +0000
Message-ID: <354190.rc2052234130@nixpkgs.nixlore.dev>
In-Reply-To: <354190.patch.dfbb8d8b83fc@nixpkgs.nixlore.dev>
References: <354190@nixpkgs.nixlore.dev> <354190.patch.dfbb8d8b83fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354190#discussion_r2052234130
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxmlxx/v3.nix b/pkgs/development/libraries/libxmlxx/v3.nix
> @@ -48,11 +94,13 @@ stdenv.mkDerivation rec {
>      };
>    };
>  
> +  doCheck = true;
> +
>    meta = with lib; {

```suggestion
  meta = {
```
