From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/nixpkgs-vet: 0.1.2 -> 0.1.4
Date: Mon, 02 Sep 2024 23:46:24 +0000
Message-ID: <339119.rc1741293447@nixpkgs.nixlore.dev>
In-Reply-To: <339119.patch.89cbfde96de1@nixpkgs.nixlore.dev>
References: <339119@nixpkgs.nixlore.dev> <339119.patch.89cbfde96de1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339119#discussion_r1741293447
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/check-by-name.sh b/maintainers/scripts/check-by-name.sh

Same here, I think. Here we can also run the new script and give a brief warning if the old one is used. Not actually sure if this would be a problem in practice, it's hard to think this through (e.g. GitHub always uses workflows from the base branch for `pull_request_target`, but we fetch and merge it with the PR head, but people might see the errors of older CI runs). Feel free to tell me that we don't need this, but I'd add it by default as a precaution :)
