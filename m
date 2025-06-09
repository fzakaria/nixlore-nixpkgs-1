From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.botocore: 1.38.9 -> 1.38.32
Date: Mon, 09 Jun 2025 17:04:08 +0000
Message-ID: <415166.c2956379338@nixpkgs.nixlore.dev>
In-Reply-To: <415166@nixpkgs.nixlore.dev>
References: <415166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415166#issuecomment-2956379338
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to patch prompt-toolkit due to https://github.com/prompt-toolkit/python-prompt-toolkit/issues/1988. At least that patch should be merged into staging-next.
