From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [23.11] espeak: apply patch to remove chromium extension
Date: Wed, 03 Apr 2024 06:39:13 +0000
Message-ID: <299180.r1975664071@nixpkgs.nixlore.dev>
In-Reply-To: <299180@nixpkgs.nixlore.dev>
References: <299180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299180#pullrequestreview-1975664071
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The hash for the patch is wrong.  You can't use plain `nix-prefetch-url` to determine `fetchpatch` result, as the point of differing from `fetchurl` is that the patch gets cleaned up in order to get more stability of the hash for such dynamically generated patches.

Also, such changes should be filed against master or staging &ndash; and a backport label could be applied to also get them to 23.11.
