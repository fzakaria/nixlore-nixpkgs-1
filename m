From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add basic x32 support
Date: Tue, 15 Apr 2025 08:42:38 +0000
Message-ID: <398802.c2804287566@nixpkgs.nixlore.dev>
In-Reply-To: <398802@nixpkgs.nixlore.dev>
References: <398802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398802#issuecomment-2804287566
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other than the `isX32` bikeshed, I think this should be uncontroversial? (**edit**: oh wait the gcc `libx32` hack...)

If this isn't 0 rebuilds I messed up. (**edit**: ok close enough, not my fault)

For some other of my x32 hacks that are, as the name suggests, work in progress, see: https://github.com/dramforever/nixpkgs/tree/add-x32-wip
