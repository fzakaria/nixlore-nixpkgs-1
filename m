From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: fix cuda support
Date: Fri, 05 Jul 2024 08:52:15 +0000
Message-ID: <324616.c2210472130@nixpkgs.nixlore.dev>
In-Reply-To: <324616@nixpkgs.nixlore.dev>
References: <324616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324616#issuecomment-2210472130
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just test that it works right, or have someone else test it (if there is a) next time, ok?

As I said I acknowledge my fault and apologize for the inconvenience. This was avoidable (by staying in scope; I could have kept the refactoring strictly at the output names without touching the environment variable). To keep the perspective, however, this kind of failures is one reason we have the unstable channels.

> it can be very finicky to build with gpu support
> what I care most about at this point is just keeping ollama working for users.

That's understandable. I'd like to improve this. On the Nixpkgs side. Introducing an easy to reach runtime test would be one way to improve long-term maintainability (a broken PoC started in https://github.com/NixOS/nixpkgs/pull/323249#discussion_r1660186816). The offending PR aimed to improve maintainability too, but it broke things.
