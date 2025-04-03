From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tree-sitter-grammars: Enable grammar testing
Date: Thu, 03 Apr 2025 04:53:42 +0000
Message-ID: <391520.c2774490871@nixpkgs.nixlore.dev>
In-Reply-To: <391520@nixpkgs.nixlore.dev>
References: <391520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391520#issuecomment-2774490871
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this is heading into staging, it might be good to try to get some fixes in before the next cycle for some of the more prolific grammars - I see `tree-sitter-nix` is listed as broken, for example. Not in this PR, obviously, but ideally we can prevent some of these breakages from making it to `nixos-unstable`.
