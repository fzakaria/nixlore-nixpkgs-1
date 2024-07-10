From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] azure-cli: move to by-name, nixfmt
Date: Wed, 10 Jul 2024 06:56:18 +0000
Message-ID: <325950.c2219705516@nixpkgs.nixlore.dev>
In-Reply-To: <325950@nixpkgs.nixlore.dev>
References: <325950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325950#issuecomment-2219705516
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW: The treewide format PR won’t touch files that have had open PRs in the past while, and will enforce formatting changed files on every new PR. So it wouldn’t reformat this file now, and it would actually enforce doing what @superherointj did here. The message you quoted was in the context of whether to hold off on doing mass reformats before the formatter exactly matches the RFC formatting guidelines, as an argument for reformatting as much of the tree ASAP as possible; see e.g. https://github.com/NixOS/nixpkgs/pull/322537#issuecomment-2197286445. There’s already been a lot of small‐scale formatting and I’m not sure it makes sense to add every single commit to `.git-blame-ignore-revs`. That said, it might be best to any include any further refactoring in this PR rather than touching the files just for mechanical changes?
