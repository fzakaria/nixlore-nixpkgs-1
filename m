From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muffon: init at 2.0.3
Date: Tue, 28 May 2024 11:22:22 +0000
Message-ID: <279560.c2134973258@nixpkgs.nixlore.dev>
In-Reply-To: <279560@nixpkgs.nixlore.dev>
References: <279560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279560#issuecomment-2134973258
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'll also want to rebase onto a more up-to-date master branch, or else these changes won't really reflect what would be the result of merging.

After locally applying above suggested changes, this builds against `master`-branch on `linux-x86_64`. It also passes `nixpkgs-review` and `nixpkgs-hammering` just fine.
