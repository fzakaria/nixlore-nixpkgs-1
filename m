From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages: don't depend on setup hooks' bash eval
Date: Thu, 28 Nov 2024 20:14:07 +0000
Message-ID: <352976.c2506718265@nixpkgs.nixlore.dev>
In-Reply-To: <352976@nixpkgs.nixlore.dev>
References: <352976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352976#issuecomment-2506718265
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther I re-built from the PR, and the broken packages now build. More specifically, it fixes https://github.com/NixOS/nixpkgs/issues/354054.
So, in any case, I will at least backport the required fixes for `certbot`. Although it would probably be preferable to simply add a backport label to the PR (which doesn't break anything nor update anything, it just unbreaks a few builds).
