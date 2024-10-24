From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre-server: add extraFlags and openFirewall options
Date: Thu, 24 Oct 2024 20:52:28 +0000
Message-ID: <350717.rc1815681736@nixpkgs.nixlore.dev>
In-Reply-To: <350717.patch.4afc48b0db74@nixpkgs.nixlore.dev>
References: <350717@nixpkgs.nixlore.dev> <350717.patch.4afc48b0db74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350717#discussion_r1815681736
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/calibre-server.nix b/nixos/modules/services/misc/calibre-server.nix
> @@ -94,8 +110,8 @@ in
>          };
>  
>          userDb = lib.mkOption {
> -          default = null;
> -          type = lib.types.nullOr lib.types.path;
> +          default = "";

Unrelated. Please factor out to a separate commit.
