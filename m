From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/slskd: refactor and add config file options
Date: Sun, 21 Jan 2024 13:39:32 +0000
Message-ID: <281075.rc1460885567@nixpkgs.nixlore.dev>
In-Reply-To: <281075.patch.4da76cc6f486@nixpkgs.nixlore.dev>
References: <281075@nixpkgs.nixlore.dev> <281075.patch.4da76cc6f486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281075#discussion_r1460885567
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/slskd.nix b/nixos/modules/services/web-apps/slskd.nix
> @@ -2,120 +2,242 @@
> [...]
>        default = false;
>      };
>  
>      settings = mkOption {
> -      description = lib.mdDoc ''
> -        Configuration for slskd, see
> -        [available options](https://github.com/slskd/slskd/blob/master/docs/config.md)
> -        `APP_DIR` is set to /var/lib/slskd, where default download & incomplete directories,

Although I appreciate the other changes in the options' descriptions, I feel like it is valuable to precise what `APP_DIR` is set to, because it's a lot refered to in upstream doc.
