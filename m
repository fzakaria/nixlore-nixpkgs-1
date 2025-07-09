From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tab: re-enable darwin tests
Date: Wed, 09 Jul 2025 21:09:21 +0000
Message-ID: <423882.c3054036684@nixpkgs.nixlore.dev>
In-Reply-To: <423882@nixpkgs.nixlore.dev>
References: <423882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423882#issuecomment-3054036684
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the rebuilds, this seems to have the opposite of the intended effect. No rebuild for darwin, but rebuilds for Linux - aka you disabled the checkPhase for Linux, too.

Also, since you have many of those PRs: Please test those with `sandbox = true`. This is what most people test with, naturally, and it would be *really* annoying if re-enabling the tests means, that most ppl can't directly verify results for those deps anymore.
