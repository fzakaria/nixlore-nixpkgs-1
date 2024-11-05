From: "akgrant43" <akgrant43@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imagemagick: include configure.xml (#353169)
Date: Tue, 05 Nov 2024 14:47:46 +0000
Message-ID: <353197.c2457373375@nixpkgs.nixlore.dev>
In-Reply-To: <353197@nixpkgs.nixlore.dev>
References: <353197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353197#issuecomment-2457373375
X-GitHub-Login: akgrant43
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You should just have force pushed instead.

It was a force push that caused the problem, and I'm not sure exactly what I did wrong.  I think it was because I committed the change locally, and then did a `rebase -i HEAD~3` instead of `HEAD~2` (and then force pushed).  I'm afraid I don't know how to undo that mistake.
