From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mihomo-party: refactor
Date: Sun, 09 Feb 2025 14:13:39 +0000
Message-ID: <378344.c2646321825@nixpkgs.nixlore.dev>
In-Reply-To: <378344@nixpkgs.nixlore.dev>
References: <378344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378344#issuecomment-2646321825
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Imho, there are way too many changes in a single commit. It's unclear which of the changes are pure refactors, which are cleaning up old cruft, which are required because of the package update etc.

It would be good to split them up in more logical pieces, which make it easier to review.
