From: "peterablehmann" <peterablehmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: add shell completions
Date: Thu, 11 Jul 2024 18:23:24 +0000
Message-ID: <319894.c2223608950@nixpkgs.nixlore.dev>
In-Reply-To: <319894@nixpkgs.nixlore.dev>
References: <319894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319894#issuecomment-2223608950
X-GitHub-Login: peterablehmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't encountered this. In the post install phase `tailscaled` isn't even called with the `completion` subcommand. I don't really see a relation to #306532.

Just to be sure I've just rebuild the package from nixpkgs master without any issue.
