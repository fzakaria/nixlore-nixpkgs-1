From: "Kek5chen" <Kek5chen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxmlxx3: 3.0.1 -> 3.2.5
Date: Mon, 21 Apr 2025 10:28:46 +0000
Message-ID: <354190.rc2052236792@nixpkgs.nixlore.dev>
In-Reply-To: <354190.rc2052234130@nixpkgs.nixlore.dev>
References: <354190@nixpkgs.nixlore.dev> <354190.rc2052234130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354190#discussion_r2052236792
X-GitHub-Login: Kek5chen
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

why not? i've seen this pattern a lot in the meta tag. some people like it, some don't. i like it.
