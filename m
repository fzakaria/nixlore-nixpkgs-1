From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firewall: install nixos-firewall-tool for iptables by default
Date: Mon, 20 Nov 2023 18:36:46 +0000
Message-ID: <268324.rc1399600727@nixpkgs.nixlore.dev>
In-Reply-To: <268324.rc1399429468@nixpkgs.nixlore.dev>
References: <268324@nixpkgs.nixlore.dev> <268324.rc1399429468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268324#discussion_r1399600727
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -425,6 +425,8 @@
>  
>  - `zfs` was updated from 2.1.x to 2.2.0, [enabling newer kernel support and adding new features](https://github.com/openzfs/zfs/releases/tag/zfs-2.2.0).
>  
> +- The iptables firewall module now installs the `nixos-firewall-tool` which allows the user to easily temporarily open ports through the firewall.

Yes, I can see where it comes from. And I agree if it had said "now installs the `nixos-firewall` tool", but not when "tool" is part of the name :-)

(Btw, I'm not a native english speaker, so my suggestion might be off.)
