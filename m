From: "txkyel" <txkyel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] yazi: 25.4.8 -> 25.5.28
Date: Fri, 13 Jun 2025 02:19:05 +0000
Message-ID: <411810.c2968780150@nixpkgs.nixlore.dev>
In-Reply-To: <411810@nixpkgs.nixlore.dev>
References: <411810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411810#issuecomment-2968780150
X-GitHub-Login: txkyel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the introduction of this version in stable, I've started getting warnings regarding https://github.com/sxyazi/yazi/pull/2752 using the ouch.yazi plugin (version [0-unstable-2025-04-12](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/by-name/ya/yazi/plugins/ouch/default.nix#L8)). Are the plugins going to be backported to match this change? If we don't intend on backporting the plugins, should this backport be reverted?
