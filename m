From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-analyzer-unwrapped: 2025-05-12 -> 2025-05-26
Date: Tue, 27 May 2025 07:08:20 +0000
Message-ID: <408835.c2911398311@nixpkgs.nixlore.dev>
In-Reply-To: <408835@nixpkgs.nixlore.dev>
References: <408835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408835#issuecomment-2911398311
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > A new version is out: https://github.com/rust-lang/rust-analyzer/releases/tag/2025-05-26
> > 
> > 
> > Is there any way to make @r-ryantm catch these predictable and scheduled updates more precisely? Every time when the bot lags, there will be some human opening a PR, and someone else does a review, and let another one merges it. The whole process requires 3 people and 2 interactions and can easily "timeout" to the next week, and we need to redo the whole process. While the bot update only requires 1 person and 0 interactions (would be even better if there is more maintainers!), and the bot can also renew the PR on new versions without costing human power. But the bot will give up if there is an active PR, even if it should be the same as the bot's change.
> 
> Should I not have opened the PR? Is there a way to nudge the bot to open the PR or should we just have waited?

There's nothing wrong to open a PR. The bot just has its own schedule and sometimes does not work for various reasons. I don't think there is a way to "ping" the bot currently. I don't know a better place to discuss these stuff and that's why I'm blaming the bot here. Sorry if it's kinda off-topic.

> > A new version is out: https://github.com/rust-lang/rust-analyzer/releases/tag/2025-05-26
> 
> I updated the PR.

Seems the `version` is still "2025-05-19". Maybe forget to `git add` the change?
