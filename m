From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Sat, 13 Sep 2025 19:02:06 +0000
Message-ID: <398587.c3288739656@nixpkgs.nixlore.dev>
In-Reply-To: <398587@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#issuecomment-3288739656
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for reviving this, but I thought it would be interesting to do so because libvirt currently has no network on guests when the NixOS firewall is enabled on the host and firewalld might be able to fix that.

After rebuilding my system with this PR and enabling both nftables and the firewalld settings, I can confirm that indeed this does fix libvirt's interaction with the NixOS nftables firewall. Everything else seems to be working as expected, including the firewalld-config and firewall-applet executables on GNOME.

I'll continue running this PR and I'll let you know if I find any issues.
