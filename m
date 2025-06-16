From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/network-interfaces: improve IPv6 support
Date: Mon, 16 Jun 2025 06:58:36 +0000
Message-ID: <417150.rc2149183602@nixpkgs.nixlore.dev>
In-Reply-To: <417150.patch.602006b0b692@nixpkgs.nixlore.dev>
References: <417150@nixpkgs.nixlore.dev> <417150.patch.602006b0b692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417150#discussion_r2149183602
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -1192,24 +1300,35 @@ in
>              encapsulation =
>                with types;
>                mkOption {
> -                type = nullOr (submodule {

Note: this is technically a breaking change, so it will have to be documented.
