From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-firewall-tool: add nftables support
Date: Sun, 15 Sep 2024 16:52:39 +0000
Message-ID: <324615.rc1760134791@nixpkgs.nixlore.dev>
In-Reply-To: <324615@nixpkgs.nixlore.dev>
References: <324615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324615#discussion_r1760134791
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool-nftables.sh b/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool-nftables.sh
> @@ -0,0 +1,49 @@
> [...]
> +    echo "Show all firewall rules:"
> +    echo " nixos-firewall-tool show"
> +    echo ""
> +    echo "Open UDP port:"
> +    echo " nixos-firewall-tool open udp 51820"
> +    echo ""
> +    echo "Reset firewall configuration to system settings:"
> +    echo " nixos-firewall-tool reset"

This can be combined into one echo with mutliline strings. Also echo already prints an empty line.
