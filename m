From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow specifying specialArgs from nixos-rebuild?
Date: Mon, 01 Jul 2024 05:35:19 +0000
Message-ID: <323717.c2199275207@nixpkgs.nixlore.dev>
In-Reply-To: <323717@nixpkgs.nixlore.dev>
References: <323717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323717#issuecomment-2199275207
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like that's a decision that lies squarely with the user. The user can set up a personal `nixos-rebuild` workflow which is, in fact, "deterministic"; and, as you've pointed out, they have plenty of capabilities to make their configuration non-"deterministic" right now.

I'm putting "deterministic" in quotes here because you seem to be using a certain specific definition of determinism (i.e. what is part of the inputs and what is not) that seems useful to you, but not everyone. We could use the same logic to say the ability to specify flake inputs, or the ability of flakes to have multiple outputs, make them non-deterministic.

@eclairevoyant I would also appreciate if you could, instead of only criticizing the proposal, try to understand the problem that it is trying to solve and offer alternative solutions.

> Also you still haven't explained what your use case is yet.

I feel like I have, but to clarify:

1. Specifically, to inject information that is available globally to all modules in the configuration, such as the name of the machine being configured
2. More generally, a way to parametrize NixOS configurations that doesn't have the problems of the listed alternatives.

Please see the linked StackOverflow thread for additional discussion; I can find more similar discussions about others encountering the same challenges, if you wish.
