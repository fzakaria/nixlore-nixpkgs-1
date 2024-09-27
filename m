From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eaphammer: init at 1.14.1
Date: Fri, 27 Sep 2024 23:13:24 +0000
Message-ID: <344298.rc1779289825@nixpkgs.nixlore.dev>
In-Reply-To: <344298.patch.32840a8e3271@nixpkgs.nixlore.dev>
References: <344298@nixpkgs.nixlore.dev> <344298.patch.32840a8e3271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344298#discussion_r1779289825
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/eaphammer/package.nix b/pkgs/by-name/ea/eaphammer/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  dnsmasq,
> +  hcxdumptool,
> +  hcxtools,
> +  libnfnetlink,
> +  libnl,
> +  libpcap,
> +  openssl,
> +  responder,

Responder might also be referenced somewhere in the source code, may need to be patched as well to be properly working.

I'm not sure if there is hostapd in `nixpkgs` right now and maybe it's needed to override to use the specific one compatible with `eaphammer`, I believe it is `hostapd` version 2.6

EDIT: Actually version 2.8, https://github.com/s0lst1c3/eaphammer/pull/77/files
