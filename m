From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Clarify commit separation convention
Date: Mon, 19 May 2025 03:12:03 +0000
Message-ID: <400934.c2889488811@nixpkgs.nixlore.dev>
In-Reply-To: <400934@nixpkgs.nixlore.dev>
References: <400934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400934#issuecomment-2889488811
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nitpick with your suggested example. You should mention that it fixes something with the linux build specifically or the Darwin build specifically because it's entirely plausible that there's one change that fixes both. I think the rule should be that each logical unit should be its own commit. For example, a PR that adds a package and fixes its own broken build should absolutely be squashed. Likewise, if it adds a package and then formats it, it should be squashed. However, if there is a PR open that formats the package and fixes its build, each of those two commits should be separate.
