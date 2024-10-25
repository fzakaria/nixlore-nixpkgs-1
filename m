From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cling: resource directory /nix/lib/clang/13.0.1 not found!
Date: Fri, 25 Oct 2024 10:17:19 +0000
Message-ID: <338372.c2437416621@nixpkgs.nixlore.dev>
In-Reply-To: <338372@nixpkgs.nixlore.dev>
References: <338372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338372#issuecomment-2437416621
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, we don't pass any relative paths when wrapping Cling so more debugging is probably needed. Maybe looking through the Cling code to see what happens when you press tab.

As far as I can tell, this doesn't affect the functionality? It produces that warning message, but if you hit enter a couple times and try to autocomplete on a prefix it knows about (like `#includ`) it works.
