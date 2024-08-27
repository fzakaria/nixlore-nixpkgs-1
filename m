From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/check-nix-format: Improve error message
Date: Tue, 27 Aug 2024 11:10:53 +0000
Message-ID: <337577.c2312256704@nixpkgs.nixlore.dev>
In-Reply-To: <337577@nixpkgs.nixlore.dev>
References: <337577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337577#issuecomment-2312256704
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's one other thing I wanted to mention but kept forgetting about:
If `ci/pinned-nixpkgs.json` differs between the last commit on the base branch and the base commit of the PR, we may want to suggest that the contributor fetch the base branch and rebase their PR on it
