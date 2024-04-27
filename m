From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-04-22
Date: Sat, 27 Apr 2024 10:47:37 +0000
Message-ID: <306080.c2080449253@nixpkgs.nixlore.dev>
In-Reply-To: <306080@nixpkgs.nixlore.dev>
References: <306080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306080#issuecomment-2080449253
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `python3Packages.urwid` tests regressed, probably after glib or related upgrades
  https://hydra.nixos.org/build/257645050/nixlog/2/tail
  (all four platforms, both python versions, review says ~300 builds block because of that)
- [x] `python3Packages.pydbus` also looks like the same gobject-introspection issue
  https://hydra.nixos.org/build/257595285/nixlog/3/tail

EDIT: both addressed by dd897ede49954633e34ae9ec694ab7be361993d2
