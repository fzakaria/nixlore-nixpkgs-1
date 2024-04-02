From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebsd: Use @rhelmot's version infra
Date: Tue, 02 Apr 2024 13:35:36 +0000
Message-ID: <300707.c2032064849@nixpkgs.nixlore.dev>
In-Reply-To: <300707@nixpkgs.nixlore.dev>
References: <300707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300707#issuecomment-2032064849
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais I don't think we should have Hydra package sets for everything, but I imagine it's just like how we have multiple `linuxPackages` package sets: sometimes one wants stable OS things, and sometimes someone wants bleeding edge.

I imagine @rhelmot et al's plans, if this all gets going, will involve some upstream FreeBSD dev too, and they'll want to quickly try integrating the bleeding edge to make sure it still works, even if regular users are still encouraged to stick with a regular BSD release.
