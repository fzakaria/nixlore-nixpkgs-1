From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libiff,libilbm: init at 0-unstable-2024-03-02
Date: Wed, 01 May 2024 14:55:08 +0000
Message-ID: <308273.rc1586386703@nixpkgs.nixlore.dev>
In-Reply-To: <308273.patch.71d8b8957344@nixpkgs.nixlore.dev>
References: <308273@nixpkgs.nixlore.dev> <308273.patch.71d8b8957344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308273#discussion_r1586386703
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libiff/package.nix b/pkgs/by-name/li/libiff/package.nix
> @@ -0,0 +1,34 @@
> +{ stdenv

Could you please follow the RFC coding style?

`nix-shell -I nixpkgs=$PWD -p nixfmt-rfc-style --run 'nixfmt pkgs/by-name/li/libiff/package.nix'`
