From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ghostty: init
Date: Mon, 03 Mar 2025 14:16:47 +0000
Message-ID: <383728.c2694542220@nixpkgs.nixlore.dev>
In-Reply-To: <383728@nixpkgs.nixlore.dev>
References: <383728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383728#issuecomment-2694542220
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, if you can do it without modifying `by-name/gh/ghostty/package.nix` then that's fine by me. There is _zero_ precedent for doing anything like this in nixpkgs. The only other terminal emulator that I can find that _even has_ a module is `foot` and it does not resort to such hacks.
