From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.anthropic: 0.46.2 -> 0.47.2
Date: Tue, 25 Feb 2025 21:53:24 +0000
Message-ID: <385086.c2683379971@nixpkgs.nixlore.dev>
In-Reply-To: <385086@nixpkgs.nixlore.dev>
References: <385086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385086#issuecomment-2683379971
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can you include link to changelog and/or diff in PR description and commit message something like [a9825be](https://github.com/NixOS/nixpkgs/commit/a9825be69712767e4424ea481de18b792ed764c7)

@kirillrdy Yep, done in bdd4bb99b88b4ecc24ae6795ebc8bd7389e581dc

> I highly recommend you split up these commits into individual PRs. Start with upgrading `anthropic`, then come back to this once `anthropic` is merged.

@aos done! Rolled back that `llm-anthropic` change. Will postpone until this PR is merged.

> You should also use our regular convention for PR titles when updating packages.

Done!

Thanks for the feedback!
