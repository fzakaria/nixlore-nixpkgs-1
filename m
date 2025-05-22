From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrangler: 3.80.1 -> 4.16.0
Date: Thu, 22 May 2025 02:07:44 +0000
Message-ID: <377334.c2899694479@nixpkgs.nixlore.dev>
In-Reply-To: <377334@nixpkgs.nixlore.dev>
References: <377334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377334#issuecomment-2899694479
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@liberodark @ezrizhu the miscommunication here is unfortunate and I hope it will not discourage either of you or others who review the discussion from contributing productively and in good faith in the future. I apologize if I misunderstood some important aspects of the history in association with #409499 in my enthusiasm to help get these updates reviewed. In my defense, #409499 did not appear referenced directly in the thread here, even via backlink, until it was closed.

I am glad a solution has been merged in #409572 .

opinion on low threshold for acknowledging shared contribution

@liberodark I think it probably makes sense to have a very low threshold to note the source and add co-authors to commits, especially if someone has ever put up a parallel PR even if you did not know about it, or, more relevant to this case, requests to be acknowledged with a very clear history of productive participation. You can usually get a user's github e-mail with `gh api "users/${username}" --jq ".id"` and add
```txt
Co-authored-by: ezrizhu <44515009+ezrizhu@users.noreply.github.com>
Co-authored-by: liberodark <4238928+liberodark@users.noreply.github.com>
```
to the commit to credit them without any risk to their privacy as long as you're careful to avoid signing someone's name on something they might actively disagree with.

Thank you for [your contributions](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+author%3Aliberodark+)!

from competing parallel PRs to a stack-first in review mentality

Personally, I think a deeper problem here is with github ;)

> "Allow PR reviewers to comment on and suggest changes to unedited lines of code"
> https://github.com/orgs/community/discussions/4452

If @ezrizhu could have more easily suggested changes to lines that had not previously been edited by simply providing a patch file from her branch, it could often avoid similar scenarios where it seems there is a need to put up a parallel PR when one has already existed for a long period of time. I suppose you can submit a PR to the OPs fork targeting the PR source branch, which would create a clear historical record and update the older one if merged. Hmm, that actually kind of seems like a reasonable solution: https://github.com/orgs/community/discussions/4452#discussioncomment-13227929 .

Wow, this has actually happened before on your fork @liberodark

- https://github.com/liberodark/nixpkgs/pull/1 -->
- https://github.com/NixOS/nixpkgs/pull/356673

Kudos to you `@`dsluijk (resisted temptation to spam). I hope someone else finds this whimsical trace a fair tributary from an otherwise slightly depraved bit of discourse. Cheers.
