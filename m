From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11]: codeblocks: 20.03 -> 25.03
Date: Sun, 29 Jun 2025 10:43:55 +0000
Message-ID: <420921.c3016579936@nixpkgs.nixlore.dev>
In-Reply-To: <420921@nixpkgs.nixlore.dev>
References: <420921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420921#issuecomment-3016579936
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The original commit removed plenty of patches - this one doesn't. Why?
> 
> Also Eval is failing.

Made a mistake when resolving the cherrypick conflict the second time around after performing a hard reset on release-24.11. Should be resolved now. Thanks for picking up on it
