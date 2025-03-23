From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copilot-language-server: fix dynamically linked error in copilot-language-server derivation
Date: Sun, 23 Mar 2025 21:33:13 +0000
Message-ID: <391748.c2746477547@nixpkgs.nixlore.dev>
In-Reply-To: <391748@nixpkgs.nixlore.dev>
References: <391748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391748#issuecomment-2746477547
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oooh right ! So this PR doesn't fix anything then?

It's not for me, but please test it yourself and correct me if I'm wrong. It seems like the autopatch script breaks the binary. Maybe it is something specific to node binaries.

While I approve the state of the code, I will only improve the PR if it solves the problem. I am not even sure how, where, or when it happens; the environment when it happens isn't clear.
