From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/avahi: Sync module defaults with upstream
Date: Tue, 03 Dec 2024 15:13:09 +0000
Message-ID: <361191.rc1867914159@nixpkgs.nixlore.dev>
In-Reply-To: <361191.patch.12c3e679d6e3@nixpkgs.nixlore.dev>
References: <361191@nixpkgs.nixlore.dev> <361191.patch.12c3e679d6e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361191#discussion_r1867914159
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
> @@ -202,22 +202,22 @@ in
> [...]
>          description = "Whether to announce the locally used domain name for browsing by other hosts.";
>        };
>      };
>  
>      nssmdns4 = lib.mkOption {
>        type = lib.types.bool;
> -      default = false;
> +      default = true;

This is the only option I have ever enabled on any of my clients. I think all the others are just announcing information into the network you are connecting to for no good reason and especially on public wifi we don't want to announce cpu information or why would we?
