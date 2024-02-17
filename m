From: "ironicbadger" <ironicbadger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] figurine: init at 1.3.0, maintainers: add ironicbadger
Date: Sat, 17 Feb 2024 14:12:52 +0000
Message-ID: <289322.rc1493342877@nixpkgs.nixlore.dev>
In-Reply-To: <289322.rc1492946389@nixpkgs.nixlore.dev>
References: <289322@nixpkgs.nixlore.dev> <289322.rc1492946389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289322#discussion_r1493342877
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

never mind, i was being stupid :)

i have made the requested changes. thanks for being so kind and patient!
