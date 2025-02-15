From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] poco: 1.13.3 -> 1.14.1
Date: Sat, 15 Feb 2025 19:22:27 +0000
Message-ID: <369312.c2661055714@nixpkgs.nixlore.dev>
In-Reply-To: <369312@nixpkgs.nixlore.dev>
References: <369312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369312#issuecomment-2661055714
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just run `$ nixpkgs-review pr --no-shell --post-result --build-args '--max-jobs 1' 369312` and wait A Lot (I use a tiny wrapper around it to call it as `nr $pr`: https://github.com/trofi/home/blob/master/bin/nr).

That means you create the pull request first and only then test using `nixpkgs-review`? I was hoping for a workflow where I could check before posting the pull request.
