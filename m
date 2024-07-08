From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rio: 0.1.0 -> 0.1.1 + mark as broken on darwin
Date: Mon, 08 Jul 2024 15:06:04 +0000
Message-ID: <325469.rc1668817939@nixpkgs.nixlore.dev>
In-Reply-To: <325469.rc1668282481@nixpkgs.nixlore.dev>
References: <325469@nixpkgs.nixlore.dev> <325469.rc1668282481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325469#discussion_r1668817939
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/rio/default.nix b/pkgs/applications/terminal-emulators/rio/default.nix
> @@ -26,6 +26,9 @@
> [...]
>  , withWayland ? !stdenv.isDarwin
>  , wayland
> +
> +, testers
> +, rio
>  }:
>  let
>    rlinkLibs = if stdenv.isDarwin then [

I don't know, just leave it marked broken
