From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Backporting strategy for yazi plugins?
Date: Sat, 14 Jun 2025 12:07:37 +0000
Message-ID: <416356.c2972689400@nixpkgs.nixlore.dev>
In-Reply-To: <416356@nixpkgs.nixlore.dev>
References: <416356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416356#issuecomment-2972689400
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would vote for backporting nothing (but I dont use stable). As this thread shows it's too hard to  guarantee not breaking yazi when backporting. Plugins dont have testsuites either, it would require a lot of effort for maintainers and reviewers to check all that. 

Now that yazi was backported, reverting would be weird as well so we should exceptionnally backport the plugins too.
