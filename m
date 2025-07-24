From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.netbox-floorplan-plugin: 0.6.0 -> 0.7.0
Date: Thu, 24 Jul 2025 21:00:49 +0000
Message-ID: <413224.c3114932186@nixpkgs.nixlore.dev>
In-Reply-To: <413224@nixpkgs.nixlore.dev>
References: <413224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413224#issuecomment-3114932186
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> lgtm, have tested locally against unstable. Will test against stable asap

I don't think that this work, since netbox 4.3 had breaking changes in the plugin system. So we won't backport this to nixos-25.05
