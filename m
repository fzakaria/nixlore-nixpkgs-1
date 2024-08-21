From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: fix wayland - remove legacy build, add deps
Date: Wed, 21 Aug 2024 09:15:55 +0000
Message-ID: <315205.c2301566204@nixpkgs.nixlore.dev>
In-Reply-To: <315205@nixpkgs.nixlore.dev>
References: <315205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315205#issuecomment-2301566204
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can we backport this to 24.05?

I don't think so, at least not replacing the `legacy` build. You could introduce a `tracy-wayland` there if you really want to, or wrap it with xwayland for the time being.
