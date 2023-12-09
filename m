From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: fix unexpected nixpkgs data scheme breakage
Date: Sat, 09 Dec 2023 16:28:12 +0000
Message-ID: <272199.c1848464741@nixpkgs.nixlore.dev>
In-Reply-To: <272199@nixpkgs.nixlore.dev>
References: <272199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272199#issuecomment-1848464741
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius 

Well, to me "contributing by sending patches via email" appeared to be synonymous to "not doing PRs" directly. But even if the whole thing appeared rather rude at first sight (personal data record being changed without prior notice, let alon consent, threat to make the fields mandatory), I do see your point and I'm glad to be able to discuss this in a less polarized manner.

In case it matters, I looked up the conversation regarding my inclusion in the file: https://github.com/NixOS/nixpkgs/pull/259915#discussion_r1351950637 . Not sure whether I wrongly squashed or merged something back then.

My point is: Yes, this is the collaboration platform currently, but whether it remains that way should depend on what the contributors want. I actually considered the whole Nix/NixOS/Nixpkgs ecosystem to be a rather promising example of how to at least minimize vendor lockin issues: E.g., we have automation that can notify between Discourse and GitHub, which is one step towards being able to contribute without being a GitHub customer (BTW, why is there no Discourse handle field in `maintainer-list.nix`?). Why not move forward from there? If it doesn't currently do so, why not extend the existing automation to notify maintainers through e-mail, Matrix or Discourse? I might look into implementing that once I figure out how to build a local test setup for the automation, considering that this one of the things that excite me about this ecosystem.

I understand that some automation might still work sub-par without allowing GitHub to be used and still decided to contribute, and I'll also be glad to offer maintainership for more packages I grasp well. In my experience, people were and are able to reach me, and if I see how to make it easier without consenting to data processing I don't like, I'll gladly do so.
