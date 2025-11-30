From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] [staging] perl-updates post 25.11
Date: Sun, 30 Nov 2025 15:37:35 +0000
Message-ID: <349743.c3592706732@nixpkgs.nixlore.dev>
In-Reply-To: <349743@nixpkgs.nixlore.dev>
References: <349743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349743#issuecomment-3592706732
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> texinfoInteractive regressed in checkPhase.
>
> Newer git versions of texinfo, since https://cgit.git.savannah.gnu.org/cgit/texinfo.git/commit/?id=89efb9bc5d, build sucecssfully, but that change doesn't backport cleanly.

This should fix it for <= 7.2 https://github.com/NixOS/nixpkgs/pull/466589
