From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish standard functions do not end up in the nixos system store path
Date: Wed, 10 Apr 2024 22:05:12 +0000
Message-ID: <303208.c2048515667@nixpkgs.nixlore.dev>
In-Reply-To: <303208@nixpkgs.nixlore.dev>
References: <303208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303208#issuecomment-2048515667
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not able to reproduce this. I created a new NixOS system, added `programs.fish.enable = true;`, installed cargo and was able to tab complete the subcommands. I suspect this is an issue with how you're installing cargo, or how you're starting fish (you didn't answer this) or something outside the package itself.
