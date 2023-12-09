From: "bycEEE" <bycEEE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snmpwn: init at 0.97b
Date: Sat, 09 Dec 2023 04:14:13 +0000
Message-ID: <265630.rc1421250553@nixpkgs.nixlore.dev>
In-Reply-To: <265630.rc1398290532@nixpkgs.nixlore.dev>
References: <265630@nixpkgs.nixlore.dev> <265630.rc1398290532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265630#discussion_r1421250553
X-GitHub-Login: bycEEE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snmpwn/package.nix b/pkgs/by-name/sn/snmpwn/package.nix

Fixed. Also changed the platform from `platforms.unix` to `platforms.linux` to match https://github.com/NixOS/nixpkgs/blob/d02151974acd5d2e1a47cee3245d97e130c3ecfa/pkgs/servers/monitoring/net-snmp/default.nix#L73.
