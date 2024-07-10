From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.llvm: add setuptools
Date: Wed, 10 Jul 2024 13:23:26 +0000
Message-ID: <325909.r2169085469@nixpkgs.nixlore.dev>
In-Reply-To: <325909@nixpkgs.nixlore.dev>
References: <325909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325909#pullrequestreview-2169085469
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on my host with AMD GPU and indeed it fixes the build [that was broken] and system is working.
If no other better solution is known atm, I think we should go ahead with this. Particularly because this unblock upgrades for those having AMD GPU.

Reviewed-by: superherointj <superherointj@users.noreply.github.com>
