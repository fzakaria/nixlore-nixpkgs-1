From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir_1_17: init at 1.17.0
Date: Thu, 13 Jun 2024 02:26:50 +0000
Message-ID: <319316.rc1637402439@nixpkgs.nixlore.dev>
In-Reply-To: <319316.patch.88abc8f5a7d9@nixpkgs.nixlore.dev>
References: <319316@nixpkgs.nixlore.dev> <319316.patch.88abc8f5a7d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319316#discussion_r1637402439
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/default.nix b/pkgs/development/beam-modules/default.nix
> @@ -43,7 +43,12 @@ let
>        elvis-erlang = callPackage ./elvis-erlang { };
>  
>        # BEAM-based languages.
> -      elixir = elixir_1_16;
> +      elixir = elixir_1_17;

This is the main switch for the elixir in nixpkgs. Switching to the new elixir will require a careful testing of each new packages. Could you not change that line ? 
I cant remember if every elixir used in nixpkgs has a fixed version , but just in case, it would be better to switch the main version later in a separate more thoroughly tested pr.
