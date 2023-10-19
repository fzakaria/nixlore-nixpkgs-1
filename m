From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/check-by-name: print failed command output
Date: Thu, 19 Oct 2023 01:15:56 +0000
Message-ID: <261693.c1769737174@nixpkgs.nixlore.dev>
In-Reply-To: <261693@nixpkgs.nixlore.dev>
References: <261693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261693#issuecomment-1769737174
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw here's a workflow run where we can see the effect of this PR, but as I suspected no extra information is printed by the `git ls-remote`: https://github.com/NixOS/nixpkgs/actions/runs/6558134544/job/17811091261#step:2:17

Anyways, I merged https://github.com/NixOS/nixpkgs/pull/261741, so this should be fixed now.
