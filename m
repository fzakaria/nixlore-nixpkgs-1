From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pritunl-client: Add optional wireguard support
Date: Wed, 25 Jun 2025 23:14:05 +0000
Message-ID: <419665.rc2167791575@nixpkgs.nixlore.dev>
In-Reply-To: <419665.patch.4e3a2b850b29@nixpkgs.nixlore.dev>
References: <419665@nixpkgs.nixlore.dev> <419665.patch.4e3a2b850b29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419665#discussion_r2167791575
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/pritunl-client/package.nix b/pkgs/by-name/pr/pritunl-client/package.nix
> @@ -17,6 +17,8 @@
>    iproute2,
>    openvpn,
>    electron,
> +  wireguard-tools,
> +  withWireguard ? false,

Why default to `false`? I think it'd be great if this is turned on by default for everyone
