From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doh-server: init
Date: Sun, 05 Jan 2025 17:26:16 +0000
Message-ID: <371075.rc1903310726@nixpkgs.nixlore.dev>
In-Reply-To: <371075.patch.ac6178baa2b7@nixpkgs.nixlore.dev>
References: <371075@nixpkgs.nixlore.dev> <371075.patch.ac6178baa2b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371075#discussion_r1903310726
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -1055,6 +1055,7 @@
>    ./services/networking/dnsmasq.nix
>    ./services/networking/dnsproxy.nix
>    ./services/networking/doh-proxy-rust.nix
> +  ./services/networking/doh-server.nix

Module addition requires a release notes entry
