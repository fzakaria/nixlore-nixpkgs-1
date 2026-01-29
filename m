From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix qt6 quick projects by also linking missing metatypes jsons
Date: Thu, 29 Jan 2026 07:33:46 +0000
Message-ID: <298345.c3815969892@nixpkgs.nixlore.dev>
In-Reply-To: <298345@nixpkgs.nixlore.dev>
References: <298345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298345#issuecomment-3815969892
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since they removed the `qt6.full` option [...]

I wondered why, and found this in the release notes (`doc/release-notes/rl-2511.section.md`):

`qt5.full` and `qt6.full` aliases have been removed. Their use has always been discouraged, and downstream projects should use `qtN.env` with the right set of packages.
