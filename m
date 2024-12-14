From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement new haskell-updates workflow
Date: Sat, 14 Dec 2024 21:16:55 +0000
Message-ID: <361143.c2543347147@nixpkgs.nixlore.dev>
In-Reply-To: <361143@nixpkgs.nixlore.dev>
References: <361143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361143#issuecomment-2543347147
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not a permanent solution, as it would mean enforcing some kind of dependency discipline in nixpkgs. There's really nothing to prevent other projects from depending on Haskell packages. It would be silly if we had to disable e.g. documentation generated using `pandoc` just so that we can keep merging `haskell-updates` into `master`.
