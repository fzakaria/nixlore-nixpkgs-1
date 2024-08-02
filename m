From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [24.05] backport fcgiwrap instances fix for local privilege escalation issue
Date: Fri, 02 Aug 2024 18:22:36 +0000
Message-ID: <331465.r2216155570@nixpkgs.nixlore.dev>
In-Reply-To: <331465@nixpkgs.nixlore.dev>
References: <331465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331465#pullrequestreview-2216155570
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Seems like we're using `using` instead of `group` in a couple of places, which incidentally works in the default config where `user == group`

**EDIT** err .. just seeing that that was intentional, disregard
