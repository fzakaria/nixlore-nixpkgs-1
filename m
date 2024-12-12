From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] python312Packages.pyslurm: 23.11.0 -> 24.5.0
Date: Thu, 12 Dec 2024 13:55:37 +0000
Message-ID: <364601.c2539025471@nixpkgs.nixlore.dev>
In-Reply-To: <364601@nixpkgs.nixlore.dev>
References: <364601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364601#issuecomment-2539025471
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're providing Slurm 24.5 in 24.11 and the python binding we initially shipped with 24.11 is too old.
