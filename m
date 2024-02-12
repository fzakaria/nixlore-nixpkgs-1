From: "redxtech" <redxtech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] mercury-browser-bin: init at 122.0.2
Date: Mon, 12 Feb 2024 22:36:48 +0000
Message-ID: <261805.c1939724496@nixpkgs.nixlore.dev>
In-Reply-To: <261805@nixpkgs.nixlore.dev>
References: <261805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261805#issuecomment-1939724496
X-GitHub-Login: redxtech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @redxtech huh, i don't even see amd64 in 122.0.2, the most recent release i see it on is 121.0.1

Yeah, it looks like they made a switch to providing `AVX`, `AVX2`, `SSE4`, and `SSE3` files, which I think are supposed to be equivalent to `amd64`, but they utilize different CPU features.

> It might be difficult to further debug this without knowing which variant you're testing. It may also be beneficial for you to push your current changes, and change this PR to WIP until it is done.

I have tried all four variants, and get the same segfault with each. I will switch this to a WIP PR and push the new changes.
