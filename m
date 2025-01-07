From: "v3rm1n0" <v3rm1n0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: #365711 causes EGL to break in sway when using nvidia
Date: Tue, 07 Jan 2025 06:21:23 +0000
Message-ID: <371697.c2574476321@nixpkgs.nixlore.dev>
In-Reply-To: <371697@nixpkgs.nixlore.dev>
References: <371697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371697#issuecomment-2574476321
X-GitHub-Login: v3rm1n0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no "default" option unfortunately. But the NVIDIA section of the wiki is quite clear about which option does what. The reason for my pr was that the "stable" option wasn't actually the stable Linux driver but the latest which is bleeding having confused so many people to they point they created overlays to fix this
