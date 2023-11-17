From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: riscv64-embedded fails to link anything, discovered as spike build failure
Date: Fri, 17 Nov 2023 01:19:53 +0000
Message-ID: <267859.c1815584311@nixpkgs.nixlore.dev>
In-Reply-To: <267859@nixpkgs.nixlore.dev>
References: <267859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267859#issuecomment-1815584311
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/266364 is the relevant PR. Maybe we can modify the environment of these platforms specifically. The principle behind the fix in the commit in question makes sense to me, but I am not sure how best to proceed.
