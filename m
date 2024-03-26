From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] myanon: init at 0.5
Date: Tue, 26 Mar 2024 08:46:43 +0000
Message-ID: <298449.c2019843120@nixpkgs.nixlore.dev>
In-Reply-To: <298449@nixpkgs.nixlore.dev>
References: <298449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298449#issuecomment-2019843120
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Indeed there is one commit ahead of the tag v0.5, this is why the hash is not the same. I would prefer to set the latest commit instead of using the tag v0.5. In this case, what should be the version number?

1. What's the reason why not using 0.5 ?
2. If you really want to use a specific commit, the version should be `unstable-at-<date>` (see example in `nixpkgs`)
3. Please mark as **resolved** all the resolved feedback I provided in the PR to make it clearer.

Thanks.
