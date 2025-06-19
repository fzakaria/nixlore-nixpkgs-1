From: "luigifab" <luigifab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] awf: 1.4.0 -> 3.0.0
Date: Thu, 19 Jun 2025 08:24:44 +0000
Message-ID: <417475.c2987189499@nixpkgs.nixlore.dev>
In-Reply-To: <417475@nixpkgs.nixlore.dev>
References: <417475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417475#issuecomment-2987189499
X-GitHub-Login: luigifab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok done, new package awf-extended instead of updating awf
I think it's better to close and open a new PR with a new branch.

One thing is missing: awf-extended can't be installed when awf is installed (files conflicts)
I'm not sure what to do.
