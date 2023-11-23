From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: migrate to prefetch-yarn-deps
Date: Thu, 23 Nov 2023 02:42:01 +0000
Message-ID: <269307.c1823757553@nixpkgs.nixlore.dev>
In-Reply-To: <269307@nixpkgs.nixlore.dev>
References: <269307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269307#issuecomment-1823757553
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please name your PRs more accurately like "migrate to fixup_yarn_lock from prefetch-yarn-deps" or "migrate to new fixup_yarn_lock implementation", otherwise it's confusing since gitlab already uses fetchYarnDeps (and the update script calls prefetch-yarn-deps)
