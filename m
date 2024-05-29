From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] wrapCC, wrapBintools: use absolute paths
Date: Wed, 29 May 2024 09:17:59 +0000
Message-ID: <314920.c2136940953@nixpkgs.nixlore.dev>
In-Reply-To: <314920@nixpkgs.nixlore.dev>
References: <314920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314920#issuecomment-2136940953
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais, I don’t think so? The main change is in 3b6195a82ee60f528852b34e097c0582734deb1e with other commits mostly fixing occasional $CC references introduced by package build systems. I’ll try to merge these separately (hence the draft status for now), but they are still required for this PR, especially stdenv stuff like gnumake and gawk.
