From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosModules.MooseFS: Improve
Date: Fri, 06 Dec 2024 19:29:12 +0000
Message-ID: <360140.rc1873880165@nixpkgs.nixlore.dev>
In-Reply-To: <360140.rc1873480138@nixpkgs.nixlore.dev>
References: <360140@nixpkgs.nixlore.dev> <360140.rc1873480138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360140#discussion_r1873880165
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/moosefs.nix b/nixos/modules/services/network-filesystems/moosefs.nix
> @@ -66,40 +46,37 @@ let
> [...]
>          enable = lib.mkOption {
>            type = lib.types.bool;
>            description = ''
> -            Enable Moosefs master daemon.
> -
> -            You need to run `mfsmaster-init` on a freshly installed master server to
> -            initialize the `DATA_PATH` directory.
> +            Enable MooseFS master daemon. The service will automatically initialize on first run.

Hi,

I understand your concern, on my side all this must be automated and industrialized.
I will therefore see about adding additional security at this point.

Best Regards
