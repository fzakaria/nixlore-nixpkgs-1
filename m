From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.joblib: update and fix lscpu warning
Date: Sat, 29 Jun 2024 18:52:25 +0000
Message-ID: <322374.c2198300523@nixpkgs.nixlore.dev>
In-Reply-To: <322374@nixpkgs.nixlore.dev>
References: <322374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322374#issuecomment-2198300523
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All failing builds seem to also fail on hydra trunk for a while.

Except for `python31{1,2}Packages.momepy`. Which seems to fail during `nixpkgs-review` consistently. And also fails on master branch.

So nothing new is broken by those changes.
