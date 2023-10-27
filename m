From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system-path: Deprecate `environment.defaultPackages` option
Date: Fri, 27 Oct 2023 07:45:22 +0000
Message-ID: <263295.rc1374193340@nixpkgs.nixlore.dev>
In-Reply-To: <263295.rc1371906452@nixpkgs.nixlore.dev>
References: <263295@nixpkgs.nixlore.dev> <263295.rc1371906452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263295#discussion_r1374193340
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
> @@ -74,29 +63,6 @@ in
>          '';
>        };
>  
> -      defaultPackages = mkOption {

Done, thanks! Is the message enough as is, or should there be more details?
