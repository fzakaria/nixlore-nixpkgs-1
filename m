From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs updater: trivialBuild -> melpaBuild
Date: Mon, 22 Jul 2024 02:31:14 +0000
Message-ID: <329008.c2241928915@nixpkgs.nixlore.dev>
In-Reply-To: <329008@nixpkgs.nixlore.dev>
References: <329008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329008#issuecomment-2241928915
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Consistence at the cost of more noisy git history is a judgement call, I guess. 

If I remove the commit that changed the repos to emacsmirror, the patch will change less than 20 lines.
Further, technically the hashes were not "changed", they were merely rewritten in SRI format.

Since the original repos are still there, I am fine with removing the mirror.

> If changes for version and hash are factored out into different commits 

Done :)
