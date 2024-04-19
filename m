From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: default fixupPhase bails if setuid files got installed
Date: Fri, 19 Apr 2024 14:36:01 +0000
Message-ID: <300635.c2066718739@nixpkgs.nixlore.dev>
In-Reply-To: <300635@nixpkgs.nixlore.dev>
References: <300635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300635#issuecomment-2066718739
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workaround is in nixpkgs master now, and nix master has the added seccomp rule as well, so I'll call this solved.
