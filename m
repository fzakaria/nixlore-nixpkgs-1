From: "makuru-org" <makuru-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: tidb
Date: Sat, 30 Nov 2024 22:21:55 +0000
Message-ID: <357606.c2509402936@nixpkgs.nixlore.dev>
In-Reply-To: <357606@nixpkgs.nixlore.dev>
References: <357606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357606#issuecomment-2509402936
X-GitHub-Login: makuru-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with making a package is, that you need a backend, where TiDB writes to and that can only be TiKV and SQLite the latter is a bad idea, because then don't have a high availability cluster and might as well, use regular MySQL instead.

I have worked on providing a package for TiKV BUT I didn't come far.
https://github.com/makuru-dd/tikv.nix
Build error: https://github.com/tikv/tikv/issues/17098
If you want to add pull requests, I be very thankful!
