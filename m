From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofimoji: 6.1.0 -> 6.2.0
Date: Sun, 10 Dec 2023 14:21:36 +0000
Message-ID: <270460.c1848979008@nixpkgs.nixlore.dev>
In-Reply-To: <270460@nixpkgs.nixlore.dev>
References: <270460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270460#issuecomment-1848979008
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why was `with lib;` removed? This seems a superfluous change for a standard version-bump.

This is my first introduction to RFC 140, so I will defer to a more senior maintainer for whether the change from `all-packages.nix` to `by-name` is appropriate.

I vaguely recall `rev = "refs/tags/${version}"` being a workaround for a bug. If the bug is fixed and `rev = version;` works, that is a good change.
