From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Fri, 27 Dec 2024 11:33:32 +0000
Message-ID: <368404.c2563607685@nixpkgs.nixlore.dev>
In-Reply-To: <368404@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#issuecomment-2563607685
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If one is that eager to test it (like me 😉), just copy the two nix files to your own config and build the package yourself. 😁
For me, that's: https://github.com/pbek/nixcfg/tree/main/apps/ghostty
I also added some theming: https://github.com/pbek/nixcfg/blob/7dca177846233172665331b17df55802020600a8/modules/mixins/ghostty.nix#L16-L40

Don't forget to do a `infocmp -x | ssh YOUR-SERVER -- tic -x -` when you want to SSH into a server with it (see https://ghostty.org/docs/help/terminfo).
