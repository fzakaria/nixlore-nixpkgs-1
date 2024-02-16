From: "ironicbadger" <ironicbadger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] figurine: init at 1.3.0, maintainers: add ironicbadger
Date: Fri, 16 Feb 2024 21:06:45 +0000
Message-ID: <289322.rc1492986378@nixpkgs.nixlore.dev>
In-Reply-To: <289322.rc1492946389@nixpkgs.nixlore.dev>
References: <289322@nixpkgs.nixlore.dev> <289322.rc1492946389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289322#discussion_r1492986378
X-GitHub-Login: ironicbadger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/figurine/package.nix b/pkgs/by-name/fi/figurine/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +}:
> +
> +let
> +  version = "1.3.0";
> +in
> +buildGoModule rec {
> +  pname = "figurine";
> +  inherit version;

It's only defined in one place. Unless I'm misinterpreting how ldflags utilises the version substituting?

I'm not morally opposed to changing it though.
