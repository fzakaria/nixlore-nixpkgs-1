From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcv-rack: 2.6.0 -> 2.6.6; add darwin support; modernize
Date: Mon, 19 Aug 2024 08:18:57 +0000
Message-ID: <332358.c2295954820@nixpkgs.nixlore.dev>
In-Reply-To: <332358@nixpkgs.nixlore.dev>
References: <332358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332358#issuecomment-2295954820
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@afh Seems to be built without errors like before, but the executable is still missing (?).

For context, ran `nix run "nixpkgs#nixpkgs-review" -- pr --print-result 332358` twice on `aarch64-darwin`, if anyone from @NixOS/darwin-maintainers wants to give this a go.
