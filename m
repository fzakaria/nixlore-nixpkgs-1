From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddm: 4.0.0 -> 4.1.0
Date: Sat, 26 Apr 2025 16:05:52 +0000
Message-ID: <400935.c2832366199@nixpkgs.nixlore.dev>
In-Reply-To: <400935@nixpkgs.nixlore.dev>
References: <400935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400935#issuecomment-2832366199
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds, but currently doesn't work properly: New version introduced some path sanity checking, which fails on our patch to change the images cache path to `$HOME/.cache/ddm`. Will need an update on the patch.
