From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] net-tools: rename from nettools
Date: Fri, 20 Jun 2025 12:51:37 +0000
Message-ID: <416056.rc2158892885@nixpkgs.nixlore.dev>
In-Reply-To: <416056.patch.39c01d22bf5f@nixpkgs.nixlore.dev>
References: <416056@nixpkgs.nixlore.dev> <416056.patch.39c01d22bf5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416056#discussion_r2158892885
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/unixtools.nix b/pkgs/top-level/unixtools.nix
> @@ -288,7 +288,7 @@ let
>          col
>          column
>        ];
> -      nettools = [
> +      net-tools = [

I think this causes the rebuilds via `name = "${pname}-${version}";` above.
