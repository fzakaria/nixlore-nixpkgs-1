From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer: 2.0.0 -> 2.1.1
Date: Fri, 12 Jul 2024 11:20:47 +0000
Message-ID: <324086.c2225362508@nixpkgs.nixlore.dev>
In-Reply-To: <324086@nixpkgs.nixlore.dev>
References: <324086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324086#issuecomment-2225362508
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This needs to be backported to 24.05 as it crashes after launch.

It also crashes on the 24.11 version built by hydra. While it was working fine before, some dependencies were upgraded and are seemingly related to the issue. Not sure how to debug this, since it starts correctly when invoked with gdb.

If I had to guess, I would assume that a backported dependency causes the crash for you and this backport will probably not fix it.
