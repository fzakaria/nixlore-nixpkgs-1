From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olm: mark as vulnerable
Date: Fri, 16 Aug 2024 15:30:41 +0000
Message-ID: <334638.c2293721481@nixpkgs.nixlore.dev>
In-Reply-To: <334638@nixpkgs.nixlore.dev>
References: <334638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334638#issuecomment-2293721481
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have refined the wording of the message slightly with an eye towards maximizing neutrality and relying on the upstream statements.

Thanks to everyone sticking with this difficult PR. This is a tough situation to thread the needle in and it’s unlikely any course of action we could take would satisfy everyone, but I hope I have done my best to take the wide range of positions into account to find the best point on the trade‐off curve under the limitations of our current warnings model. It’s a shame that this situation has arisen, and it will be painful in one way or another no matter what we do, but I feel confident that this is broadly reasonable, and I would rather be overly cautious here than leave users uninformed while waiting to see if anyone manages to create a practical exploit or publishes more vulnerabilities.

Given the approvals from the two maintainers of this package and other contributors, the large amount of feedback received, and the unlikelihood that continued waiting would change the immediate situation meaningfully, I intend to merge this before the end of the day, and the backport to 24.05 within the next couple of days. As I said before, I will continue to follow the situation and do what I can to move the Matrix ecosystem in Nixpkgs forward from this issue.
