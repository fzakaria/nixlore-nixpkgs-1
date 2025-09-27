From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: Removal of uneeded argument
Date: Sat, 27 Sep 2025 18:01:52 +0000
Message-ID: <313981.c3341951496@nixpkgs.nixlore.dev>
In-Reply-To: <313981@nixpkgs.nixlore.dev>
References: <313981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313981#issuecomment-3341951496
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this finished now or what? BTW, we will have nixf-diagnose in [#438559](https://github.com/NixOS/nixpkgs/pull/438559)

nixf-diagnose is now ready to review, hopefully soon merged.

While it supports flagging unused arguments, it doesn't support auto-fixing these, yet. But this will allow us to run other tools to remove them and then enforce them with nixf-diagnose.
