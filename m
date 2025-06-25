From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcpelauncher-{client,ui-qt}: 1.3.0-qt6 -> 1.4.0-qt6
Date: Wed, 25 Jun 2025 05:47:43 +0000
Message-ID: <419783.c3003417308@nixpkgs.nixlore.dev>
In-Reply-To: <419783@nixpkgs.nixlore.dev>
References: <419783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419783#issuecomment-3003417308
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for updating! I cannot test it atm, could you check:

1. output depends on sdl3 (`nix path-info --recursive ./result | grep sdl3`)
2. mcpelauncher-ui-qt launches minecraft
