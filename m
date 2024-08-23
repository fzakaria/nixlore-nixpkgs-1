From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oama: init at 0.14
Date: Fri, 23 Aug 2024 23:04:26 +0000
Message-ID: <335989.c2307908273@nixpkgs.nixlore.dev>
In-Reply-To: <335989@nixpkgs.nixlore.dev>
References: <335989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335989#issuecomment-2307908273
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The formatting PR check is complaining about the generated file because I am not running the output of cabal2nix through the formatter in the update script

I imagine it would be easier to just run the output of `cabal2nix` through `nixfmt`, unless someone can suggest a way to opt-out of formatting.

Other than that, this LGTM.
