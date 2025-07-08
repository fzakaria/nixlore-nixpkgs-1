From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] redis: 7.2.7 -> 7.4.2
Date: Tue, 08 Jul 2025 14:46:13 +0000
Message-ID: <399462.c3049257661@nixpkgs.nixlore.dev>
In-Reply-To: <399462@nixpkgs.nixlore.dev>
References: <399462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399462#issuecomment-3049257661
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Force pushing without the commits to later add new ones closes the PR automatically without an option to re-open.

That only happens when you close the PR first, then force-push to the branch. Then you can't re-open. Just don't close the PR, but force-push to it anyway.
