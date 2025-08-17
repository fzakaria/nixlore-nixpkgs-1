From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proper channel for requesting new packages?
Date: Sun, 17 Aug 2025 21:44:46 +0000
Message-ID: <425040.c3194671766@nixpkgs.nixlore.dev>
In-Reply-To: <425040@nixpkgs.nixlore.dev>
References: <425040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425040#issuecomment-3194671766
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure how you had concluded the closing should be uncontroversial given there're very different views and perspectives from the users of NixOS and from the contributors of NixOS with regard to the usefulness of raising the packages request via issues.

Honestly the consensus among contributors on the PR and this issue is much stronger than the consensus the vast majority of issues in Nixpkgs get, especially relating to development processes, and it has had more discussion than many RFCs. I do not think more discussion is likely to result in different decisions here. Can you explain what kind of discussion or procedure would be required for you to be okay with the outcome here?

There was some disagreement on mass closing all package request issues, but even there I don’t think the case of “no responses and no reactions” was controversial at all; I suggested it as a reasonable subset of safely‐closable issues months ago. (IIRC @adamcstephens was opposed to closing en masse but had no objection to doing so for that subset? He can correct me if I’m wrong there.)

> As I can see, as soon as you close these issues, the original creators of those issues almost immediately responded very quickly with confuse. That means they're still very interested in seeing those packages in Nixpkgs.

I’m not saying they’re not still interested, but I don’t think you can draw this conclusion from the reaction; it mostly means that they respond to GitHub notifications. I do think that leaving an explanatory message when closing will help avoid confusion.

> That means although the issues have 0 reactions and 0 comments, it doesn't mean the issue is stall and the package request issue can still be served as a tracking issue for future interests and progress.

I’m not sure what definition of “stalled” wouldn’t cover these issues, and the limited utility of package request issues for tracking the addition of most packages was discussed extensively earlier in this issue.
