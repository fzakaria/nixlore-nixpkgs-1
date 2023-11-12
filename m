From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome/at-spi2-core: fix disabling a11y in all contexts
Date: Sun, 12 Nov 2023 04:44:44 +0000
Message-ID: <265886.c1807001533@nixpkgs.nixlore.dev>
In-Reply-To: <265886@nixpkgs.nixlore.dev>
References: <265886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265886#issuecomment-1807001533
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This merge broke `nixosTests.udisk2` (bisected) and thus is blocking nixos-unstable channel.  Hydra log: https://hydra.nixos.org/build/240495929/nixlog/1/tail

EDIT: apparently resolved within several hours.  I haven't tried to find out how/where.
