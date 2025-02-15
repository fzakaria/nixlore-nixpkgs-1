From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eaphammer: init at 1.14.1
Date: Sat, 15 Feb 2025 20:41:48 +0000
Message-ID: <344298.rc1957187812@nixpkgs.nixlore.dev>
In-Reply-To: <344298.rc1779289825@nixpkgs.nixlore.dev>
References: <344298@nixpkgs.nixlore.dev> <344298.rc1779289825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344298#discussion_r1957187812
X-GitHub-Login: D3vil0p3r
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

Yes, hostapd does not need to be added. The package now compiles the needed hostapd lib.
