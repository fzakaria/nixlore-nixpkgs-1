From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Detangle Python `krb5` dependency mess
Date: Thu, 08 Aug 2024 19:20:19 +0000
Message-ID: <333058.rc1710141942@nixpkgs.nixlore.dev>
In-Reply-To: <333058.rc1709682300@nixpkgs.nixlore.dev>
References: <333058@nixpkgs.nixlore.dev> <333058.rc1709682300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333058#discussion_r1710141942
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6661,6 +6659,8 @@ self: super: with self; {
>  
>    krakenex = callPackage ../development/python-modules/krakenex { };
>  
> +  krb5 = callPackage ../development/python-modules/krb5 {};

Done
