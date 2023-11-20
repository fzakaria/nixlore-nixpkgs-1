From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firewall: install nixos-firewall-tool for iptables by default
Date: Mon, 20 Nov 2023 17:56:17 +0000
Message-ID: <268324.rc1399556066@nixpkgs.nixlore.dev>
In-Reply-To: <268324.rc1399429468@nixpkgs.nixlore.dev>
References: <268324@nixpkgs.nixlore.dev> <268324.rc1399429468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268324#discussion_r1399556066
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -425,6 +425,8 @@
>  
>  - `zfs` was updated from 2.1.x to 2.2.0, [enabling newer kernel support and adding new features](https://github.com/openzfs/zfs/releases/tag/zfs-2.2.0).
>  
> +- The iptables firewall module now installs the `nixos-firewall-tool` which allows the user to easily temporarily open ports through the firewall.

The ...tool ;)
