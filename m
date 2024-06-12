From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.neotest-playwright: add telescope dependency
Date: Wed, 12 Jun 2024 13:30:19 +0000
Message-ID: <319314.c2163017100@nixpkgs.nixlore.dev>
In-Reply-To: <319314@nixpkgs.nixlore.dev>
References: <319314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319314#issuecomment-2163017100
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see 

> From the logs of the nixvim test suite, it seems necessary:
> https://buildbot.nix-community.org/api/v2/logs/99776/raw_inline

Would be nice to have a similar test in nixpkgs too. As you mentioned on chat, a requireCheck with neotest as dependency should catch this.
