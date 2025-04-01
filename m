From: "supinie" <supinie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnsprcy : 0.2.0 -> 0.3.2
Date: Tue, 01 Apr 2025 12:49:52 +0000
Message-ID: <395109.c2769253445@nixpkgs.nixlore.dev>
In-Reply-To: <395109@nixpkgs.nixlore.dev>
References: <395109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395109#issuecomment-2769253445
X-GitHub-Login: supinie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few nits:

- Make sure to format with `nixfmt <file>` to appease some of the checks (see https://github.com/NixOS/nixfmt)
- At the moment, I see the version changes being included in the maintainer commit, not the update commit?
- The build fails for me unless I change `tag` to `rev`
- Could you also change the update commit message to something like `cnsprcy: 0.2.0 -> 0.3.0` (like the PR title); the current wording is a bit ambiguous

Thanks again for the PR, hope you get your first contribution merged soon!
