From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Avoid top-level `with ...;` in `pkgs/development/haskell-modules`
Date: Sun, 31 Mar 2024 21:11:14 +0000
Message-ID: <299015.c2028905994@nixpkgs.nixlore.dev>
In-Reply-To: <299015@nixpkgs.nixlore.dev>
References: <299015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299015#issuecomment-2028905994
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing there was controversy about the shortening and making consistent names from `lib`, `pkgs.lib`, and `builtins`, I have omitted those changes from this PR. 

I'm more interested in seeing the removal of top-level with than I am pained by the inconsistency of `lib`, `pkgs.lib`, `builtins`, and so forth.
