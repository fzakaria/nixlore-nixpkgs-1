From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshBootstrapTools: remove overlay, prune tools, use tar.xz archive
Date: Tue, 19 Mar 2024 17:47:21 +0000
Message-ID: <295557.c2007790617@nixpkgs.nixlore.dev>
In-Reply-To: <295557@nixpkgs.nixlore.dev>
References: <295557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295557#issuecomment-2007790617
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think all the issues are resolved and i'd like to move forward in getting the tools built on hydra so i can do the second part of this change to use the new tools. the code has been in an inconsistent state for over a year where it was not possible, without changes,  to use newly built tools for the bootstrap.

i'll let this sit for another 24 hours or so and if no objections will merge. thanks for all the reviews and matrix discussions!
