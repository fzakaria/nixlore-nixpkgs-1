From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwritten style guides should be written
Date: Wed, 30 Jul 2025 13:46:26 +0000
Message-ID: <387072.c3136428674@nixpkgs.nixlore.dev>
In-Reply-To: <387072@nixpkgs.nixlore.dev>
References: <387072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387072#issuecomment-3136428674
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If my understanding here is correct, https://github.com/NixOS/nixpkgs/pull/419593#discussion_r2242701274 should probably be made more clear, since I can't find any documentation about this. And if my understanding is not correct, it should _definitely_ be made more clear :)

Side note: The only documentation I can find about keeping _anything_ in scope is in `CONTRIBUTING.md`, about reviewers keeping the scope of their reviews narrow:

> When doing a review: ...
>
> - Focus on the proposed changes and keep the scope narrow.

But does this actually make sense? I thought best practice was to review the entire change set for any changes that need to be made: https://www.chiark.greenend.org.uk/~sgtatham/quasiblog/code-review-antipatterns/#round-trips
