From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] catspeak: init at 0.4.0
Date: Fri, 30 May 2025 00:40:39 +0000
Message-ID: <404932.c2920899991@nixpkgs.nixlore.dev>
In-Reply-To: <404932@nixpkgs.nixlore.dev>
References: <404932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404932#issuecomment-2920899991
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there, I’m sorry for leaving this hanging – I should have taken a more definitive position to begin with rather than leaving this in limbo. I commented in the first place due to @Aleksanaa asking about its suitability in the development room on Matrix, to which I replied that it didn’t seem suitable for inclusion, pointed to the contribution guidelines, and offered to explain on the PR.

I appreciate that unfortunately not all PRs are assessed to the same standards due to the large volume of contributions and the variety of committers reviewing them, but even if they require some judgement calls I don’t think it’s unfair or discriminatory to apply our written guidelines here, and I think that a 70‐line `cowsay` clone submitted by the author that is not present in any other software repository is not something we want to commit to the costs of carrying indefinitely in Nixpkgs – more because of what it would imply about our general criteria for inclusion than because of anything about this specific example.

Of course, if another committer disagrees strongly with me about this PR’s suitability for merging then they should feel free to speak up. But I think that we have to draw the line somewhere and someone has to make these calls; I don’t think that this package meets the requirements for additions to Nixpkgs, so I’m going to close this PR now to hopefully settle the matter. I do think it is unfortunate that this PR went through several rounds of review before that, and I can understand that would be frustrating; I hope it doesn’t discourage you from contributing to Nixpkgs further.
