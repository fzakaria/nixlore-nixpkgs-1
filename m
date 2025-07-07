From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stalwart-mail: Fix spam-filter missing from `/etc`
Date: Mon, 07 Jul 2025 22:22:06 +0000
Message-ID: <422909.r2995370633@nixpkgs.nixlore.dev>
In-Reply-To: <422909@nixpkgs.nixlore.dev>
References: <422909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422909#pullrequestreview-2995370633
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few more nitpicks:

- add "Closes <pr>" for both the existing PRs that update stalwart (make sure to add "Closes" before both, otherwise they won't be closed)
- you probably should squash some of the commits (e.g., the ones fixing the spam-filter package should just be merged into the first some)
- the commit adding yourself to `maintainer-list.nix` should come first

Otherwise, LGTM I think
