From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release: fixup evaluation of tested job (firefox)
Date: Sun, 15 Oct 2023 10:44:46 +0000
Message-ID: <261161.c1763350375@nixpkgs.nixlore.dev>
In-Reply-To: <261161@nixpkgs.nixlore.dev>
References: <261161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261161#issuecomment-1763350375
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We got an eval now.  It's a slight mystery to me how `firefox-unwrapped` got transformed to `xulrunner` attribute, but I see no issue.
https://hydra.nixos.org/build/238291828#tabs-constituents
