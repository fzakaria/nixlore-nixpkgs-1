From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cbqn: 0.8.0 -> 0.9.0
Date: Tue, 22 Apr 2025 01:31:58 +0000
Message-ID: <393072.c2819831935@nixpkgs.nixlore.dev>
In-Reply-To: <393072@nixpkgs.nixlore.dev>
References: <393072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393072#issuecomment-2819831935
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the input.

The thoughts I have on fetchSubmodules is that we don't have any patch at the moment and that it seems to be unhappy with newer version of submodules (it will not build).  Also we don't really use much git metadata and we have fixed input with hash as well, so probably no problems with reproducibility.

What do you think? @sternenseemann @AndersonTorres
