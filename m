From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: refactoring of `package` option
Date: Sun, 26 Nov 2023 00:43:36 +0000
Message-ID: <267261.c1826454737@nixpkgs.nixlore.dev>
In-Reply-To: <267261@nixpkgs.nixlore.dev>
References: <267261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267261#issuecomment-1826454737
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh oops sorry! Not exactly, this is still needed!

Now that https://github.com/NixOS/nixpkgs/pull/270013 is merged though, I think this should be simplified to take an unwrapped version, and apply `wrapSway` to it.

It would be a breaking change, but anyone who's setting `programs.sway.package` right now needs to be using workarounds anyway to get it to work.
