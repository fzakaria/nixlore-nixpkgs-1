From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: fix unexpected nixpkgs data scheme breakage
Date: Sat, 09 Dec 2023 17:08:20 +0000
Message-ID: <272199.c1848583981@nixpkgs.nixlore.dev>
In-Reply-To: <272199@nixpkgs.nixlore.dev>
References: <272199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272199#issuecomment-1848583981
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RaitoBezarius 
> 
> Well, to me "contributing by sending patches via email" appeared to be synonymous to "not doing PRs" directly. But even if the whole thing appeared rather rude at first sight (personal data record being changed without prior notice, let alon consent, threat to make the fields mandatory), I do see your point and I'm glad to be able to discuss this in a less polarized manner.
> 
> In case it matters, I looked up the conversation regarding my inclusion in the file: https://github.com/NixOS/nixpkgs/pull/259915#discussion_r1351950637 . Not sure whether I wrongly squashed or merged something back then.
> 
> My point is: Yes, this is the collaboration platform currently, but whether it remains that way should depend on what the contributors want. I actually considered the whole Nix/NixOS/Nixpkgs ecosystem to be a rather promising example of how to at least minimize vendor lockin issues: E.g., we have automation that can notify between Discourse and GitHub, which is one step towards being able to contribute without being a GitHub customer (BTW, why is there no Discourse handle field in `maintainer-list.nix`?). Why not move forward from there? If it doesn't currently do so, why not extend the existing automation to notify maintainers through e-mail, Matrix or Discourse? I might look into implementing that once I figure out how to build a local test setup for the automation, considering that this one of the things that excite me about this ecosystem.
> 
> I understand that some automation might still work sub-par without allowing GitHub to be used and still decided to contribute, and I'll also be glad to offer maintainership for more packages I grasp well. In my experience, people were and are able to reach me, and if I see how to make it easier without consenting to data processing I don't like, I'll gladly do so.

Sorry for the tension, I felt also quite threatened by the GDPR argument which felt to me quite orthogonal as it didn't appear to me that your profile was PII per se. Nonetheless, putting this aside.

I have suggested multiple times to work on independence efforts but all of that takes time, I think I do my fair share of that. Nevertheless, we only have finite time and energy. I don't want to get my energy drained in endless discussions on the ideal move to a better platform, especially when it's only discussions, I do prefer actions.

Either case, I am working on pinging maintainers of security concerns and for this, the authentication has to go through GitHub (we don't have another silo of users, no LDAP, nothing.), I cannot really do anything about it, we don't have another ecosystem to authenticate people and maintainer-list is the only anchor for the permissions, in the absence of a link, I will simply not offer authentication to those users on the platform and disable all potential security notifications. I was under the hypothesis that this would be too much of a deal breaker compared to adding a GitHub handle which can be clearly found inside the commit history and for which I believed was just an overlook as I was not able to pinpoint the original PR.

Anyhow, I present my sincere apologies to you and potentially @Tomkoid who may also disagree on this addition.
