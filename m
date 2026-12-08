From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFromGitHub: re-fetch upon version changes
Date: Tue, 08 Dec 2026 15:50:18 +0000
Message-ID: <294068.c7522428464@nixpkgs.nixlore.dev>
In-Reply-To: <294068@nixpkgs.nixlore.dev>
References: <294068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294068#issuecomment-7522428464
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Nix RFC Proposal NixOS/rfcs#171 was closed due to author-related issues, and we didn't have a chance to reach the conclusion there.

Nevertheless, given the existence of `config.fetchedSourceNameDefault` introduced in PR #316668, this PR should not be the implementation even if the community decided to move toward this direction.
