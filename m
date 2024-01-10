From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tree-wide: build with openexr 3
Date: Wed, 10 Jan 2024 19:45:03 +0000
Message-ID: <279949.c1885598125@nixpkgs.nixlore.dev>
In-Reply-To: <279949@nixpkgs.nixlore.dev>
References: <279949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279949#issuecomment-1885598125
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle that is what I proposed at first, but it was rejected by the openexr package maintainer: https://github.com/NixOS/nixpkgs/pull/279061#issuecomment-1879879530

> changing every package that depends on openexr to v3 carte blance without checking the dependencies of each package explicitly seems like a mistake.
