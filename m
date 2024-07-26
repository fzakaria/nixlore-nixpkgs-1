From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.selectors2: drop
Date: Fri, 26 Jul 2024 20:11:58 +0000
Message-ID: <330024.c2253439191@nixpkgs.nixlore.dev>
In-Reply-To: <330024@nixpkgs.nixlore.dev>
References: <330024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330024#issuecomment-2253439191
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although with all that said, the upstream repository is archived, there are no in‐tree users, only [4 reverse dependencies](https://www.wheelodex.org/projects/selectors2/rdepends/) on PyPI, and it only exists to polyfill the standard [`selectors`](https://docs.python.org/3/library/selectors.html) library. Let’s drop it.
