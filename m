From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] workflows/check-cherry-picks: post review comments
Date: Fri, 30 May 2025 05:28:30 +0000
Message-ID: <412068.c2921272875@nixpkgs.nixlore.dev>
In-Reply-To: <412068@nixpkgs.nixlore.dev>
References: <412068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412068#issuecomment-2921272875
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I disagree. Anyone who can merge a PR can also [dismiss](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/reviewing-changes-in-pull-requests/dismissing-a-pull-request-review) a "Request changes" review.

All's well until you have to (force) push multiple times, and you'll be spammed with a message and request changes.

This is exactly why https://github.com/NixOS/nixpkgs/commit/38003ce53b4815bb1bc0250c3fd8de0da741faf9 [was reverted](https://github.com/NixOS/nixpkgs/pull/361388) .

With the reason being:

> I will now always get a notification even if no human has responded to my PR.

> Yeah. Annoying.

(https://github.com/NixOS/nixpkgs/pull/361388#issuecomment-2513955535)
