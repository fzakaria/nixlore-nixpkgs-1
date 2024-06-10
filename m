From: "MilesCranmer" <MilesCranmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Get julia working on aarch64-darwin
Date: Mon, 10 Jun 2024 03:16:04 +0000
Message-ID: <317900.c2157115627@nixpkgs.nixlore.dev>
In-Reply-To: <317900@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900#issuecomment-2157115627
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's weird, it goes through all the Julia tests in `make test`. I can see the LinearAlgebra tests running fine.

Although I will note I can't actually start the Julia binary stored in `./result/bin/julia` from my regular terminal – I get the SIGKILL issue there too. I assumed it was due to not understanding nix and maybe from there being missing things on my `LD_PRELOAD` or something (since the tests within the build run fine). But now I'm not sure.
