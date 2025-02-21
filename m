From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: replace substituteAll with replaceVars (the end)
Date: Fri, 21 Feb 2025 08:01:19 +0000
Message-ID: <376800.c2673845208@nixpkgs.nixlore.dev>
In-Reply-To: <376800@nixpkgs.nixlore.dev>
References: <376800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376800#issuecomment-2673845208
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke all ISOs, log e.g.
https://hydra.nixos.org/build/290580097/nixlog/1/tail
Specifically, the change to `nixos/modules/installer/cd-dvd/iso-image.nix`.
