From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] writeShellApplication: Document and extend arguments
Date: Mon, 29 Jan 2024 17:52:20 +0000
Message-ID: <280592.rc1469984814@nixpkgs.nixlore.dev>
In-Reply-To: <280592.rc1452753743@nixpkgs.nixlore.dev>
References: <280592@nixpkgs.nixlore.dev> <280592.rc1452753743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280592#discussion_r1469984814
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -152,19 +152,30 @@ rec {
>      , meta ? { }
>      , allowSubstitutes ? false
>      , preferLocalBuild ? true
> -    }:
> +    , ...
> +    }@args:

I think so yeah
