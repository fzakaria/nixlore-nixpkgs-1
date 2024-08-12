From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {nix,lix,stdenv}: log hook information only if NIX_DEBUG >= 1; provide means to set it
Date: Mon, 12 Aug 2024 16:20:48 +0000
Message-ID: <331383.c2284409212@nixpkgs.nixlore.dev>
In-Reply-To: <331383@nixpkgs.nixlore.dev>
References: <331383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331383#issuecomment-2284409212
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closed because #331560 has landed. I'll commence work on this:

> Make a speculative stdenv patch that uses structured logging, in particular the log level mechanism. I expect this PR to generate commentary and not be merged in the end, but it may serve as a place to discuss how the stdenv ought to interweave with Nix logging.
