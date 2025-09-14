From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Sun, 14 Sep 2025 13:22:06 +0000
Message-ID: <398587.rc2347326581@nixpkgs.nixlore.dev>
In-Reply-To: <398587.rc2347225848@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.rc2347225848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2347326581
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewalld/default.nix b/nixos/modules/services/networking/firewalld/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +{
> +  imports = [
> +    ./service.nix
> +    ./settings.nix
> +    ./zone.nix
> +  ];
> +
> +  options.services.firewalld = {

Makes sense. Although the nftables module also defines a service, so it makes me wonder if they should both be in `services` (or both in `networking`).

Kinda off topic, I'm just asking as I'm interested in your opinion 🙂
