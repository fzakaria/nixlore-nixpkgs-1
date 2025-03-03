From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs{28,29}: remove
Date: Mon, 03 Mar 2025 23:05:13 +0000
Message-ID: <386593.c2695767633@nixpkgs.nixlore.dev>
In-Reply-To: <386593@nixpkgs.nixlore.dev>
References: <386593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386593#issuecomment-2695767633
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was wondering if it would make sense to get rid of the `emacsNativeComp` symbol, since it is now the default behavior.

When we enabled native-comp by default, we turn `emacsNativeComp` into a deprecated alias.  

Turning old aliases into `throw` and removing old `throw`s are done regularly using a script.  No need to do it here.
