From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] libxml2: bump to tip of 2.14 branch
Date: Wed, 18 Jun 2025 17:27:27 +0000
Message-ID: <414734.c2985135990@nixpkgs.nixlore.dev>
In-Reply-To: <414734@nixpkgs.nixlore.dev>
References: <414734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414734#issuecomment-2985135990
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All known CVEs are fixed on 24.11 already by https://github.com/NixOS/nixpkgs/pull/399595, and there will probably not be a staging cycle for 24.11 before EOL.

As to 25.05, that too is on 2.13.8 still. We'd need to backport everything, starting from the upgrade to 2.14, all the test case fixes, and then this one.
