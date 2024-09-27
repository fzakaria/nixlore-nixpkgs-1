From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eaphammer: init at 1.14.1
Date: Fri, 27 Sep 2024 23:17:19 +0000
Message-ID: <344298.rc1779293108@nixpkgs.nixlore.dev>
In-Reply-To: <344298.rc1779289825@nixpkgs.nixlore.dev>
References: <344298@nixpkgs.nixlore.dev> <344298.rc1779289825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344298#discussion_r1779293108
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

Regarding the issue with `hostapd` It is mentioned that the specific `hostapd` to use is already contained in `eaphammer`'s repository : 

> [DEPRECATED UNTIL FURTHER NOTICE... use hostapd from s0lst1c3/eaphammer repo] Hostapd 2.6 patched with a trimmed version of hostapd-wpe for use in eaphammer
