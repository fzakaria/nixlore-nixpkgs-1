From: "leNEKO" <leNEKO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_bitwig:_5.2.7_=E2=86=92_5.3.1?=
Date: Fri, 21 Feb 2025 20:18:37 +0000
Message-ID: <383776.rc1966121313@nixpkgs.nixlore.dev>
In-Reply-To: <383776.patch.69c3800390e2@nixpkgs.nixlore.dev>
References: <383776@nixpkgs.nixlore.dev> <383776.patch.69c3800390e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383776#discussion_r1966121313
X-GitHub-Login: leNEKO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix

Hello :)

> Linux PulseAudio: This backend is no longer supported by Bitwig Studio 
([release notes](https://downloads-secure.bitwig.com/5.3.1/Release-Notes-5.3.1.html?__token__=st=1740168990.0~exp=1740169590.0~hmac=39de3c0a7abeb38fbcba8c1e4ec4ea83944bb34ebbb66b192e6c465b185c5b93&source_url=/dl/Bitwig%20Studio/5.3.1/release_notes/))

i suppose we can remove the `pulseaudio` dependencies ?
