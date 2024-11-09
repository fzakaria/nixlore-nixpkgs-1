From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] keybase-gui: 6.2.4 -> 6.4.0
Date: Sat, 09 Nov 2024 10:08:58 +0000
Message-ID: <336886.c2466157761@nixpkgs.nixlore.dev>
In-Reply-To: <336886@nixpkgs.nixlore.dev>
References: <336886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336886#issuecomment-2466157761
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason that `meta.platforms` is set to `x86_64-linux` only? It seems to build at least on `aarch64` as well.
