From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: experiment with a hook based alternative to buildGoModule
Date: Thu, 28 Nov 2024 08:37:33 +0000
Message-ID: <353526.c2505542683@nixpkgs.nixlore.dev>
In-Reply-To: <353526@nixpkgs.nixlore.dev>
References: <353526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353526#issuecomment-2505542683
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea of moving to a hook based alternative, but I think it will need some discussion on how exactly such a future builder would look like. Maybe you can make your experiment consumable via an out-of-tree flake for now, so people can evaluate and test it? This is what was done for gomod2nix (which didn't end up in nixpkgs in the end).
Also, notice there is another hook-based experiment in https://github.com/adisbladis/gobuild.nix. :)
