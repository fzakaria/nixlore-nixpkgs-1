From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway-unwrapped: 1.10.1 -> 1.11
Date: Wed, 11 Jun 2025 15:59:24 +0000
Message-ID: <415154.c2963374840@nixpkgs.nixlore.dev>
In-Reply-To: <415154@nixpkgs.nixlore.dev>
References: <415154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415154#issuecomment-2963374840
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same with `nixos-25.05` now, probably because the backport of this was merged:
https://hydra.nixos.org/build/300121832#tabs-buildsteps

Why was this even backported?  I see no fixes in the release, just changes and new features.
