From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.reflex: disable flaky test
Date: Wed, 09 Jul 2025 18:29:09 +0000
Message-ID: <423001.c3053607716@nixpkgs.nixlore.dev>
In-Reply-To: <423001@nixpkgs.nixlore.dev>
References: <423001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423001#issuecomment-3053607716
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Before i had tuned my machines with the correct max-jobs and max-cores per job, I also frequently saw flaky build failures with nixpkgs-review. Once I tuned my machines to have a minimum of 4 cores and 8GB RAM per job however the problem mostly went away. The nixpksg-review `--eval local` spilling into swap however is difficult to account for...

I have a 14-core 38GB M3 Max and run `nixpkgs-review` with `--max-jobs=4` so this one fell inside your approach. (Well, 3.5 cores/build). It drove me a little nuts trying to isolate it.
