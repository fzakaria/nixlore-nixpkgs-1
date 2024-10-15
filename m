From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: 5.9.2 -> 5.9.6
Date: Tue, 15 Oct 2024 03:32:38 +0000
Message-ID: <348420.rc1800400885@nixpkgs.nixlore.dev>
In-Reply-To: <348420.rc1798943220@nixpkgs.nixlore.dev>
References: <348420@nixpkgs.nixlore.dev> <348420.rc1798943220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348420#discussion_r1800400885
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/iaito/default.nix b/pkgs/tools/security/iaito/default.nix
> @@ -13,7 +13,7 @@
>  
>  let
>    pname = "iaito";
> -  version = "5.9.4";
> +  version = "5.9.6";

Ohh thanks for this. I actually used `nix-update` which seems to be not able to do the right thing with `iaito`.
I will try to work on it in a seperate PR while keep this PR scoped only for radare2.
