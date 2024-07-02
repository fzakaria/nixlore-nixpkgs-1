From: "Djabx" <Djabx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapper: fix timeline options type
Date: Tue, 02 Jul 2024 16:17:28 +0000
Message-ID: <324083.rc1662818738@nixpkgs.nixlore.dev>
In-Reply-To: <324083.rc1662806311@nixpkgs.nixlore.dev>
References: <324083@nixpkgs.nixlore.dev> <324083.rc1662806311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324083#discussion_r1662818738
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
> @@ -23,6 +23,8 @@ let
>        "yes"
>      else if v == false then
>        "no"
> +    else if isInt v then
> +      "\"${v}\""

Yes sorry, I'm dumb, and answered to quickly; sorry about that.
