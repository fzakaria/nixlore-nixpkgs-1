From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: remove `python` from dependencies
Date: Mon, 15 Apr 2024 15:56:19 +0000
Message-ID: <304313.rc1566021208@nixpkgs.nixlore.dev>
In-Reply-To: <304313.patch.9d5b57fde3e1@nixpkgs.nixlore.dev>
References: <304313@nixpkgs.nixlore.dev> <304313.patch.9d5b57fde3e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304313#discussion_r1566021208
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -306,40 +291,6 @@ let
>      };
>  
>      passthru = {
> -      shellPath = "/bin/fish";
> -      tests = {
> -        nixos = lib.optionalAttrs stdenv.isLinux nixosTests.fish;

Do not drop this either.
