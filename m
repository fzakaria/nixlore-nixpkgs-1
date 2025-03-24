From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: Support mounting images with more than 16 layers (backport to 24.11)
Date: Mon, 24 Mar 2025 19:17:19 +0000
Message-ID: <392435.c2749167428@nixpkgs.nixlore.dev>
In-Reply-To: <392435@nixpkgs.nixlore.dev>
References: <392435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392435#issuecomment-2749167428
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At first glance the changes in here look exactly the same as in the PR to master. We don't need two manually created PRs: We can merge the one to master, and then automatically backport via label.

Alternatively, you'll need to manually cherry-pick the commit once the PR is merged to master with the `-x` option.
