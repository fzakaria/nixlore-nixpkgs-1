From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.6.6 -> 0.6.7
Date: Mon, 23 Sep 2024 20:49:23 +0000
Message-ID: <343697.c2369354888@nixpkgs.nixlore.dev>
In-Reply-To: <343697@nixpkgs.nixlore.dev>
References: <343697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343697#issuecomment-2369354888
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of note, it seems to succeed due to the cached build if I try to run the build step again, but if I run with `--rebuild`, the test fails again.
