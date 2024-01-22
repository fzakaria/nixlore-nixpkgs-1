From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dolibarr: add package option
Date: Mon, 22 Jan 2024 23:59:29 +0000
Message-ID: <264661.c1905047677@nixpkgs.nixlore.dev>
In-Reply-To: <264661@nixpkgs.nixlore.dev>
References: <264661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264661#issuecomment-1905047677
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I spent a lot of time trying to teach our CI and many other pieces of infrastructure to do a lot of things. Alas, all of that takes time.

Thanks for all your contributions.  I do not mean to push you to implement those.  My point is that compared to informing **all** potential reviewers of modules you maintain that you want to be pinged for **every** PRs, including trivial ones, teaching CI to do that is more practical. 

> Usually, git blame / git log (on this module, this was quite trivial to obtain from the web UI…) is sufficient IMHO.

I already know that and I do ping related people for **non-trivial** PRs.

I used to ping related people for trivial ones.  However, I feel that some of them are not responsive.  So I seldom do this nowadays.

Anyway, thanks for the advice.

> You could have verified using git blame to conclude that both authors were the same: me.

I think you miss my point.  My point is that checking the module history **alone** is enough to find **all** people related to the module.

> I would ask you in the future to please avoid merging PRs on packages/modules I am maintainer of without giving me time to review

Will try to do that.  Also, please note that this request from you adds an extra burden to my review workflow, which will have negative effect to my contributions.

> a lot of maintainers are like me in that regard

I am willing to also treat their packages and modules like yours.  However, I cannot do that because I do not know who they are.  I would appreciate it if someone, maybe future me, teaches CI to ping related people for all module PRs.

Also, please note that there are other reviewers like me.

> adding an option like package looks trivial, but we had many instances of subtle issues because the way to construct the final package requires final tweaks and touchups inside the NixOS module and passing naively a naked package can destroy that final processing phase

> I strongly disagree with the fact this is not the reviewers' duty to ping related people for every PR regarding a NixOS module, except if such people declined to be pinged.

I still think it is fine for **trivial** module PRs to be reviewed and merged without noticing its maintainers.  You fail to change my opinion because your argument about "tweaks and touchups" does not make sense to me.

I do not understand what those issues are and why this PR causes them.  Could you elaborate that?  After this PR is applied, if the value of the `package` option is default, isn't this module is equivalent to the old one?  And if they are equivalent, all those "tweaks and touchups" you mention do not matter.

I will probably change my opinion if you help me understand your argument about "tweaks and touchups" more.

> I would not expect reviewers who are not expert matter in a package (or the module) to know that aspect of the packaging.

Same as above: reviewers do not need to know that to review an **equivalent** (definition can be found above) PR.
