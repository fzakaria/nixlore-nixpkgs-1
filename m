From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix `legacyPackages` performance
Date: Thu, 10 Jul 2025 10:11:52 +0000
Message-ID: <423290.c3056734803@nixpkgs.nixlore.dev>
In-Reply-To: <423290@nixpkgs.nixlore.dev>
References: <423290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423290#issuecomment-3056734803
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The eval performance comparison uses the stable CLI, not flakes, so those times won't improve; they're already good in this regard.

Also that p value seems way too low, probably because it's measuring the [wrong thing](https://github.com/NixOS/nixpkgs/pull/395113#discussion_r2197204116).
