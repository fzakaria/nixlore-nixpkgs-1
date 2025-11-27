From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] [staging] perl-updates post 25.11
Date: Thu, 27 Nov 2025 10:38:22 +0000
Message-ID: <349743.c3585174304@nixpkgs.nixlore.dev>
In-Reply-To: <349743@nixpkgs.nixlore.dev>
References: <349743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349743#issuecomment-3585174304
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

texinfoInteractive regressed in checkPhase.

Newer git versions of texinfo, since https://cgit.git.savannah.gnu.org/cgit/texinfo.git/commit/?id=89efb9bc5d, build sucecssfully, but that change doesn't backport cleanly.
