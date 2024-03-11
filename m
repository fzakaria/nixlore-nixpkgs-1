From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.bin.dvisvgm: 3.0.3 -> 3.1.2
Date: Mon, 11 Mar 2024 00:22:59 +0000
Message-ID: <294817.c1987431649@nixpkgs.nixlore.dev>
In-Reply-To: <294817@nixpkgs.nixlore.dev>
References: <294817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294817#issuecomment-1987431649
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I saw for [#293894 (comment)](https://github.com/NixOS/nixpkgs/pull/293894#issuecomment-1984388119) was that it's caused by issue with GS detection in autotools (it failed to compile with implicitly defined `exit` function).

We are distributing the wrong version of dvisvgm anyway. For 23.11, we ought to be distributing v3.0.4, which fixes the libgs issue. I have already tested the 23.11 fix, I just figured these changes should start from master.
