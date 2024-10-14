From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: fix race between namespace setup and resolvconf
Date: Mon, 14 Oct 2024 06:19:50 +0000
Message-ID: <348305.c2410121025@nixpkgs.nixlore.dev>
In-Reply-To: <348305@nixpkgs.nixlore.dev>
References: <348305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348305#issuecomment-2410121025
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the scripted ones do pass on Hydra.  It's the networkd ones that block the channel.  See e.g.
https://hydra.nixos.org/build/274771827#tabs-constituents
