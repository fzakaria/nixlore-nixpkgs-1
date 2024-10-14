From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-spice: 0.6.0 -> 0.7.0
Date: Mon, 14 Oct 2024 02:24:12 +0000
Message-ID: <347635.c2409799366@nixpkgs.nixlore.dev>
In-Reply-To: <347635@nixpkgs.nixlore.dev>
References: <347635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347635#issuecomment-2409799366
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds sorry I forgot to update here, I've built it many times on an aarch64-darwin machine and hasn't failed. I think it might be a hydra thing?

I havent been able to figure out a neat way to disable that test on darwin yet, since it seems to just loop through a directory of test files and run them

if you want to hold off I will try to handle the test this week
