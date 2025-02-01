From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows: switch to NIXPKGS_CI specific variables
Date: Sat, 01 Feb 2025 11:28:02 +0000
Message-ID: <373935.c2628913928@nixpkgs.nixlore.dev>
In-Reply-To: <373935@nixpkgs.nixlore.dev>
References: <373935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373935#issuecomment-2628913928
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As this is not backported, this action now fails with (some?) backport PRs after they're merged:

I had the same errors on every backport PR I did. After doing the backport of this in #378508, those seem to be gone now.
