From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwritten style guides should be written
Date: Mon, 25 Aug 2025 09:34:37 +0000
Message-ID: <387072.c3219537189@nixpkgs.nixlore.dev>
In-Reply-To: <387072@nixpkgs.nixlore.dev>
References: <387072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387072#issuecomment-3219537189
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If my understanding here is correct, [#419593 (comment)](https://github.com/NixOS/nixpkgs/pull/419593#discussion_r2242701274) should probably be made more clear, since I can't find any documentation about this. And if my understanding is not correct, it should _definitely_ be made more clear :)
> 
> Side note: The only documentation I can find about keeping _anything_ in scope is in `CONTRIBUTING.md`, about reviewers keeping the scope of their reviews narrow:
> 
> > When doing a review: ...
> > 
> > * Focus on the proposed changes and keep the scope narrow.
> 
> But does this actually make sense? I thought best practice was to review the entire change set for any changes that need to be made: [chiark.greenend.org.uk/~sgtatham/quasiblog/code-review-antipatterns#round-trips](https://www.chiark.greenend.org.uk/~sgtatham/quasiblog/code-review-antipatterns/#round-trips)

I was reading this, I feel having one pr that touches more than one package. However it should be made clear to change to title to something like `windows.sdk: fix meta; skeditor: 1.0.2 -> 1.0.3`.
