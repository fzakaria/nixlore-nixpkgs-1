From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github/PULL_REQUEST_TEMPLATE: re-think PR testing
Date: Tue, 26 Nov 2024 09:39:10 +0000
Message-ID: <353578.c2500125611@nixpkgs.nixlore.dev>
In-Reply-To: <353578@nixpkgs.nixlore.dev>
References: <353578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353578#issuecomment-2500125611
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the template is already quite long and a pain to go through when filing new PRs and (to a lesser extent) reading them

I forgot to reply to this:

The info which the template intends to ask authors to provide is the sort of information that any reviewer would need to ascertain anyways before merging: Is the intention sound, does the code do what is intended without breaking anything unexpectedly.
  
I think it's faster and easier for everyone involved to ask people to provide such information up-front rather than reviewers needing to manually ask and/or wait for it (directly or indirectly) during the review. If it wasn't clear how much QA was done for instance, I'd have to ask the author to explain. That would require at least two comments and those add up to usually ~2 days of delay.

At least, that is the intention. If you think some pieces of this info are significantly less interesting to reviewers than others, we should explicitly mention that so that PR authors can prioritise.
