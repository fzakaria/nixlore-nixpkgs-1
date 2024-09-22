From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.proton-vpn-network-manager: 0.5.2 -> 0.6.3
Date: Sun, 22 Sep 2024 13:21:41 +0000
Message-ID: <343208.rc1770553838@nixpkgs.nixlore.dev>
In-Reply-To: <343208.patch.3e2bf57c9cd1@nixpkgs.nixlore.dev>
References: <343208@nixpkgs.nixlore.dev> <343208.patch.3e2bf57c9cd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343208#discussion_r1770553838
X-GitHub-Login: natsukium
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

```suggestion
  proton-vpn-network-manager-openvpn = throw "proton-vpn-network-manager-openvpn functionality was integrated in the proton-vpn-network-manager module"; # added 2024-09-20
  proton-vpn-network-manager-wireguard = throw "proton-vpn-network-manager-wireguard functionality was integrated in the proton-vpn-network-manager module"; # added 2024-09-20
```
The date format should be YYYY-MM-DD to clean up aliases with a script.
https://github.com/NixOS/nixpkgs/blob/9c711566cde5929768e311413eaa2399631624ce/maintainers/scripts/remove-old-aliases.py#L56-L61
