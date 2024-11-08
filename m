From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2024-09-12 -> nightly-2024-11-07
Date: Fri, 08 Nov 2024 16:56:20 +0000
Message-ID: <354516.c2465276730@nixpkgs.nixlore.dev>
In-Reply-To: <354516@nixpkgs.nixlore.dev>
References: <354516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354516#issuecomment-2465276730
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: Ruffle does not seem to build on my M1 Mac Mini at `master`, due to [an issue with coreaudio-sys and Nix](https://github.com/RustAudio/coreaudio-sys/issues/78). I tried to find a solution, but most of what is written is about dev shells and not derivations, and my attempts to prod this problem haven't yielded anything. I haven't seen any other derivation that seems to have a solution for this either.
