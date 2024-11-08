From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {apache,caddy,nginx}: not "before" ACME certs using DNS validation
Date: Fri, 08 Nov 2024 09:44:03 +0000
Message-ID: <336412.rc1834029582@nixpkgs.nixlore.dev>
In-Reply-To: <336412.patch.b432e86cafe1@nixpkgs.nixlore.dev>
References: <336412@nixpkgs.nixlore.dev> <336412.patch.b432e86cafe1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336412#discussion_r1834029582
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

What was the reason behind removing this?
