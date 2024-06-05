From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: allow running shellcheck on generated systemd scripts
Date: Wed, 05 Jun 2024 20:54:49 +0000
Message-ID: <311394.c2150946743@nixpkgs.nixlore.dev>
In-Reply-To: <311394@nixpkgs.nixlore.dev>
References: <311394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311394#issuecomment-2150946743
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like this should be something that can be enabled per-unit, with the global setting acting as the default.

@ElvishJerricco that's already how it's done. There is a global switch (defaults to `false` for now) and a per-unit switch that defaults to the value of the global switch.

So it's possible to enable or disable this on a per-unit basis, independent of the global option.
