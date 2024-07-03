From: "k3d3" <k3d3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_prusa-slicer_2.7.4_=E2=86=92_2.8.0?=
Date: Wed, 03 Jul 2024 00:47:43 +0000
Message-ID: <322910.c2204795935@nixpkgs.nixlore.dev>
In-Reply-To: <322910@nixpkgs.nixlore.dev>
References: <322910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322910#issuecomment-2204795935
X-GitHub-Login: k3d3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OrcaSlicer appears to also not distribute tarballs - though I'm not sure how far the two have deviated from each other, would [this PR](https://github.com/NixOS/nixpkgs/pull/324086) help at all?

Also the AppImage (and I assume the no-longer-available release tarball) is a pre-built binary - is that something that's suitable for nixpkgs packaging?
