From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Backporting strategy for yazi plugins?
Date: Fri, 13 Jun 2025 11:18:33 +0000
Message-ID: <416356.c2970034686@nixpkgs.nixlore.dev>
In-Reply-To: <416356@nixpkgs.nixlore.dev>
References: <416356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416356#issuecomment-2970034686
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do you find out whether a version included breaking changes? For example e6d4a7a05207 - that did backport yazi with an upgrade of the minor version (`25.4.8 -> 25.5.28`). Most notably the changelog for `25.5.28` lists breaking changes, although this seems to be a patch release 👀 ?

On one hand we want patch releases to be backported, right? But if they break stuff in their patch releases, I feel uneasy about this.
