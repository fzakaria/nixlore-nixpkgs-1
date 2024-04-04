From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: fix cross compilation
Date: Thu, 04 Apr 2024 01:11:02 +0000
Message-ID: <299031.c2035902599@nixpkgs.nixlore.dev>
In-Reply-To: <299031@nixpkgs.nixlore.dev>
References: <299031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299031#issuecomment-2035902599
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see how c4492425adabbe8e75515753590baf1bf51766ca is needed since #298515 has been merged to `staging` and will probably land in `master` the coming weeks.

Additionally, from what I know, `xdg-utils` not cross-compiling does not prevent a chromium/electron cross compilation build from succeeding.

Amjoseph, who is responsible for most of the cross-compilation work in chromium, added `xdg-utils.meta.broken` conditionals for this.

I am fine with the cross-compilation fix for chromium (and by proxy electron) itself.
But also note that I won't notice any issues with it if there are some, because I don't know much about cross-compilation.

Would you mind dropping your `xdg-utils` fix from this PR (because #298515 has been merged instead of this) and rebase and re-target master?

Thanks.
