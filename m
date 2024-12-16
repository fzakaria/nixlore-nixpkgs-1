From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSEnv environments get garbage collected while open
Date: Mon, 16 Dec 2024 13:10:44 +0000
Message-ID: <365399.c2545595636@nixpkgs.nixlore.dev>
In-Reply-To: <365399@nixpkgs.nixlore.dev>
References: <365399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365399#issuecomment-2545595636
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that this is specifically linked to `buildFHSEnv` as it only builds a package like everything else in the devenv. It's more likely a edgecase of `nix run` which should likely setup gc-roots until the shell exits.
