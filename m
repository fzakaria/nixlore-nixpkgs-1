From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: update nixSyntaxHighlight
Date: Wed, 18 Jun 2025 02:32:49 +0000
Message-ID: <414380.c2982439185@nixpkgs.nixlore.dev>
In-Reply-To: <414380@nixpkgs.nixlore.dev>
References: <414380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414380#issuecomment-2982439185
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tried to run `nixpkgs-review` on this, but it failed spectacularly after trying to build the C++ hardening tests for some reason.

Not sure if it's related, but building on Darwin was failing for me earlier today, had to get the commit from this PR to resolve it.

https://github.com/NixOS/nixpkgs/pull/417500
