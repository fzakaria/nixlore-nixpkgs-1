From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/check-cherry-picks: fix silent failure
Date: Tue, 27 May 2025 18:12:25 +0000
Message-ID: <411476.c2913493288@nixpkgs.nixlore.dev>
In-Reply-To: <411476@nixpkgs.nixlore.dev>
References: <411476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411476#issuecomment-2913493288
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The check-cherry pick action ran 11x times for other events/actors than "opened by nixpkgs-ci" since this was merged to the release branches. The latter are surely OK, otherwise the backport would have failed. Let's see whether I can retrigger the remaining runs manually after this is merged.
