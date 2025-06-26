From: "marcovr" <marcovr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pritunl-client: Add optional wireguard support
Date: Thu, 26 Jun 2025 10:26:35 +0000
Message-ID: <419665.rc2168738327@nixpkgs.nixlore.dev>
In-Reply-To: <419665.rc2167791575@nixpkgs.nixlore.dev>
References: <419665@nixpkgs.nixlore.dev> <419665.rc2167791575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419665#discussion_r2168738327
X-GitHub-Login: marcovr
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

Oh I just assumed it would be preferred if by default it stays the way it was.
But in that case I'll change the default to true :+1:
