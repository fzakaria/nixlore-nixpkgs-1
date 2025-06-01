From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: systemd-resolved Detected conflict on hostname
Date: Sun, 01 Jun 2025 02:05:38 +0000
Message-ID: <412777.c2926278050@nixpkgs.nixlore.dev>
In-Reply-To: <412777@nixpkgs.nixlore.dev>
References: <412777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412777#issuecomment-2926278050
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like misconfig, not a bug. Do you have [multiple mDNS resolvers running](https://wiki.archlinux.org/title/Avahi#Installation)? If so, fix that.
