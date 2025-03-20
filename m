From: "opsroller" <opsroller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "emacs: set `FD_SETSIZE` and `DARWIN_UNLIMITED_SELECT` on darwin"
Date: Thu, 20 Mar 2025 23:33:35 +0000
Message-ID: <391475.c2741883968@nixpkgs.nixlore.dev>
In-Reply-To: <391475@nixpkgs.nixlore.dev>
References: <391475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391475#issuecomment-2741883968
X-GitHub-Login: opsroller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that the `DARWIN_UNLIMITED_SELECT` flag _is_ probably unnecessary, though - if anything, it should say [`_DARWIN_UNLIMITED_SELECT`](https://developer.apple.com/library/archive/documentation/System/Conceptual/ManPages_iPhoneOS/man2/select.2.html) and since the patch works as-is, it implies that this flag doesn't affect anything here and can be removed.

Can we connect at some point to actually step thru the issue? I'd really like to help you solve the frustrations, I too have dealt with them, but they usually pop up when in `JavaScript/TypeScript` and the issue is the actual Node server process that it spawns. It literally exhausts all system resources until you start getting popups about not being able to allocate memory for an application. My fear is that the way the emacs-lsp plugin is launching the LSP servers is making them children which is the likely underlying culprit.
