From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teller: 1.5.6 -> 2.0.7
Date: Tue, 28 May 2024 15:12:47 +0000
Message-ID: <314308.c2135481775@nixpkgs.nixlore.dev>
In-Reply-To: <314308@nixpkgs.nixlore.dev>
References: <314308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314308#issuecomment-2135481775
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbraud I agree that [your proposal to use testers.versionCheck](https://github.com/NixOS/nixpkgs/pull/314308#discussion_r1617190315) would be better than the manual `installCheckPhase`, but I would propose to consider migrating to this approach in a future PR where we attempt to reenable the selection of tests in the `checkPhase` that can be executed successfully in the nix sandbox. Definitely feel free to counter if you feel strongly this should be better resolved prior to merging this PR or know of a simpler way of resolving it than I can currently imagine ;).
