From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {apache,caddy,nginx}: not "before" ACME certs using DNS validation
Date: Fri, 08 Nov 2024 17:08:31 +0000
Message-ID: <336412.rc1834763188@nixpkgs.nixlore.dev>
In-Reply-To: <336412.rc1834029582@nixpkgs.nixlore.dev>
References: <336412@nixpkgs.nixlore.dev> <336412.rc1834029582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336412#discussion_r1834763188
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/common/acme/server/default.nix b/nixos/tests/common/acme/server/default.nix
> @@ -54,11 +54,6 @@ let
>    testCerts = import ./snakeoil-certs.nix;
>    domain = testCerts.domain;
>  
> -  resolver = let
> -    message = "You need to define a resolver for the acme test module.";

I should yes 😅 my nix ide has been in turmoil recently, this is a good reason to fix it
