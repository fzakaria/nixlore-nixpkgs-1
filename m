From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "git-lfs: 3.5.1 -> 3.6.0"
Date: Wed, 04 Dec 2024 15:25:54 +0000
Message-ID: <361780.c2517773567@nixpkgs.nixlore.dev>
In-Reply-To: <361780@nixpkgs.nixlore.dev>
References: <361780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361780#issuecomment-2517773567
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, it is not a regression. I noticed a darwin failure because this update was not cached yet when I tried to build `git-lfs`.
Actually, several tests are failing when building with the darwin sandbox enabled. Reverting this commit will have no effect on this.
I will work on a fix and create a separate PR.
