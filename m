From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stormlib: 9.22 -> 9.23
Date: Tue, 23 Apr 2024 02:05:14 +0000
Message-ID: <305444.c2071275312@nixpkgs.nixlore.dev>
In-Reply-To: <305444@nixpkgs.nixlore.dev>
References: <305444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305444#issuecomment-2071275312
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's helpful info, but I'd rather not block this PR which isn't introducing any regressions, i.e. it's a strict improvement over the current state. In the interest of keeping things moving, I'd lean towards marking it broken and solving the darwin issue in another PR.
