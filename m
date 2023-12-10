From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainer-list: make `github`, `githubId` mandatory fields
Date: Sun, 10 Dec 2023 17:11:51 +0000
Message-ID: <273220.c1849023914@nixpkgs.nixlore.dev>
In-Reply-To: <273220@nixpkgs.nixlore.dev>
References: <273220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273220#issuecomment-1849023914
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @zeuner 
I have been following this whole situation since yesterday and I am starting to be annoyed by your behavior. 
You are being disrespectful towards @RaitoBezarius by directing a lot of accusations towards him on multiple posts on multiple platforms, and this even though from what I have seen he has been perfectly respectful towards you and even apologized, then took the time to pedagogically explain the reasons for his initial change. Your behavior is starting to feel like bullying. 
You are turning this issue to an "all-fields" war by posting messages on numerous discussions, capturing valuable time and energy from other contributors. 
In substance, you have not been able to convince me that having your `githubId` on the `maintainer-list.nix` file is actually damaging to you: I don't think your `githubId` is actually PII, whatever you decide to publish on your github profile is PII. Furthermore, you have willingly written this `githubId` information in `nixpkgs` git history, so having it in `maintainer-list.nix` is not any more harmful to you. 
The current mode of contribution of this community is through github and I understand you are not happy with that and you'd prefer `nixpkgs` contributions not being locked in a propriatary software. This is another discussion that is certainly important to have, but this PR is not the place for it. If that topic is important to you, I'd urge you to create an RFC or a work group in order to come up with a realistic alternative proposal for `nixpkgs` hosting. If you go deeper on the matter you'll see a lot of prior work has already be done.
In the meanwhile, nothing stops you from creating a totally pseudonymous github account, add this account to `maintainer-list.nix` and be done with it. The goal here is not to exclude anybody but to create tools and automations to keep the high expectancy of what the maintainer role should be. In my honest opinion, and given what I just said about the possibility you have to contribute under a pseudonyme (you would not be the first un the community to have a throwable github account for your nixpkgs contributions), it is clearly more valuable for the community to have automations around security and packages update work than allowing people to leave the `github` field empty on the `maintainer-list.nix` file when all that information is already findable on the git repository.
