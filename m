From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.proton-vpn-network-manager: 0.5.2 -> 0.6.3
Date: Sun, 22 Sep 2024 13:30:32 +0000
Message-ID: <343208.rc1770555896@nixpkgs.nixlore.dev>
In-Reply-To: <343208.rc1770553838@nixpkgs.nixlore.dev>
References: <343208@nixpkgs.nixlore.dev> <343208.rc1770553838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343208#discussion_r1770555896
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -395,6 +395,8 @@ mapAliases ({
>    prometheus_client = prometheus-client; # added 2021-06-10
>    prompt_toolkit = prompt-toolkit; # added 2021-07-22
>    protonup = protonup-ng; # Added 2022-11-06
> +  proton-vpn-network-manager-openvpn = throw "proton-vpn-network-manager-openvpn functionality was integrated in the proton-vpn-network-manager module"; # added 20-09-2024
> +  proton-vpn-network-manager-wireguard = throw "proton-vpn-network-manager-wireguard functionality was integrated in the proton-vpn-network-manager module"; # added 20-09-2024

Done.
