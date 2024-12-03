From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/avahi: Sync module defaults with upstream
Date: Tue, 03 Dec 2024 17:58:04 +0000
Message-ID: <361191.rc1868175908@nixpkgs.nixlore.dev>
In-Reply-To: <361191.rc1867914159@nixpkgs.nixlore.dev>
References: <361191@nixpkgs.nixlore.dev> <361191.rc1867914159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361191#discussion_r1868175908
X-GitHub-Login: frederictobiasc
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

> especially on public wifi we don't want to announce cpu information or why would we?

I agree that probably nobody cares about CPU information on a public Wi-Fi. However, I don't see where this does any harm.
