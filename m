From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwayland-run: init at 0.0.2
Date: Sun, 17 Dec 2023 01:59:13 +0000
Message-ID: <273453.c1859013075@nixpkgs.nixlore.dev>
In-Reply-To: <273453@nixpkgs.nixlore.dev>
References: <273453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273453#issuecomment-1859013075
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems to work, but putting both weston, cage and mutter in the closure is quite excessive. In `share/wlheadless/wlheadless.conf` it seems weston is the default compositor, and cage and mutter are simply configurable options. Lets remove those
>
Yeah agreed.


> Up for discussion is, should we set cage as the default compositor?
>
I think it's better to  keep upstream's defaults.


> Instead of propagating the runtime dependencies, please wrap the `bin/` entrypoints instead.
>
I'll take a look tomorrow. Thanks for the suggestion.
