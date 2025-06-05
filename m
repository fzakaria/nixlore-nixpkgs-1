From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postfix: add slow domain
Date: Thu, 05 Jun 2025 14:05:09 +0000
Message-ID: <381789.c2944578444@nixpkgs.nixlore.dev>
In-Reply-To: <381789@nixpkgs.nixlore.dev>
References: <381789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381789#issuecomment-2944578444
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before merging, I genuinely took time to weigh the pros and cons. I saw a PR that had been sitting for over 70 days with 3 approvals and no blocking reviews. While I understand that not everyone will agree with the decision, satisfying all parties in such cases is difficult, especially when there is a lack of active maintainership on a given module.

There are different types of maintainers: some provide early feedback, some react only post-merge. Some maintainers (like me) try to ensure that things move forward when they appear to be stalling. I interpreted the silence after multiple approvals as implicit consent, not pending controversy.

I recognise the concerns raised, especially around the long-term maintainability of the module. I have already taken the initiative to revert the changes out of respect for the process and the project. I hope we can collectively use this as an opportunity to improve how we communicate, document expectations, and resolve open discussions more explicitly, especially on modules that lack dedicated maintainers.

Let’s also be mindful to raise objections **earlier** and clearly mark unresolved discussions as **blockers** when needed. This would help everyone (including those stepping in to help move things forward) to make better informed decisions.

On a more **personal note** now, I want to express something that I have been holding in for a while.

As someone who regularly contributes and tries to help move things forward, it is super demotivating to be blamed after the fact, especially when I act in good faith, within the norms of the project (e.g., waiting for reviews and approvals), and try to balance momentum with caution.

This is not the first time I have received critical feedback only after merging a PR... and I will be totally honest: **it takes a toll**. I have found myself hesitating more and even reducing my contributions lately, because it sometimes feels like no matter how much care I put into things, it is not seen or appreciated, **only the perceived mistakes are**.

Of course, I am a grown up person and I do not expect agreement all the time, but I would appreciate it if we could engage **with a bit more empathy**. Constructive feedback is essential and I am always open to it... but so is maintaining a collaborative and supportive tone. We are **all** volunteers here, and I believe most of us are doing our best with the time and context we have.

Let’s work together to improve communication both before and after merges, so contributors and maintainers feel empowered, not discouraged, please.
