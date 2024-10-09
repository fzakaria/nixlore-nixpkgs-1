From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] git: 2.46.0 -> 2.47.0
Date: Wed, 09 Oct 2024 20:43:55 +0000
Message-ID: <347274.r2358273393@nixpkgs.nixlore.dev>
In-Reply-To: <347274@nixpkgs.nixlore.dev>
References: <347274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347274#pullrequestreview-2358273393
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@KSJ2000, please remove all commits from this PR that are unrelated to the `git` upgrade.

I suggest also reverting the `nixfmt` changes. A tree-wide reformat is coming, and there's no need to do a formatting change on a minor version bump.
