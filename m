From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ubdsrv: init at v1.1-rc1 and enable as dependency of libnbd
Date: Wed, 25 Oct 2023 02:11:14 +0000
Message-ID: <263235.rc1371023873@nixpkgs.nixlore.dev>
In-Reply-To: <263235.patch.3a1bf5496333@nixpkgs.nixlore.dev>
References: <263235@nixpkgs.nixlore.dev> <263235.patch.3a1bf5496333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263235#discussion_r1371023873
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnbd/default.nix b/pkgs/development/libraries/libnbd/default.nix
> @@ -8,6 +8,8 @@
>  , fuse
>  , fuse3
>  , gnutls
> +, ubdsrv

Are you interested in maintaining libnbd too?
