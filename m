From: "Gastove" <Gastove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDotnetModule seems to break when specifying the projectFile and setting packNupkg=true?
Date: Wed, 18 Jun 2025 23:55:50 +0000
Message-ID: <283430.c2986070180@nixpkgs.nixlore.dev>
In-Reply-To: <283430@nixpkgs.nixlore.dev>
References: <283430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283430#issuecomment-2986070180
X-GitHub-Login: Gastove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also having this issue. It's especially confounding with packaging library code that doesn't produce a binary. 

@ryanseipp is there any chance you'd be willing to open a PR with your changes? Or -- @anpin / @corngood, y'all were so helpful with other dotnet challenges, any chance you'd be willing to advise on this one? I'm happy to help fix this, but I would love a little guidance on what a good solution looks like. (I'm probably going to go hack about with this too, we'll see if I come up with anything that works.)
