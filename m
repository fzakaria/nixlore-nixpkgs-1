From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add CPU model support to target platform
Date: Sat, 29 Jun 2024 14:25:18 +0000
Message-ID: <313539.c2198212857@nixpkgs.nixlore.dev>
In-Reply-To: <313539@nixpkgs.nixlore.dev>
References: <313539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313539#issuecomment-2198212857
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't want to see us with _three_ different ways to configure this — two is already too many, and if we put this in without getting rid of (or at least properly deprecating, with a plan to remove — e.g. by implementing the old interface on top of the new one), there's no guarantee we won't end up stuck with three.

(Personally I feel it'd be much easier to get rid of the `gcc` system options than architecture.nix, because they could easily be reimplemented on top of this, but I don't really care which one goes, as long as we don't end up with three.)
