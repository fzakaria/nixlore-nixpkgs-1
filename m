From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.posthog: 4.2.0 -> 5.0.0
Date: Fri, 20 Jun 2025 10:02:36 +0000
Message-ID: <417790.c2990653071@nixpkgs.nixlore.dev>
In-Reply-To: <417790@nixpkgs.nixlore.dev>
References: <417790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417790#issuecomment-2990653071
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m also in favor of merging this PR. `aider-chat-with-playwright` is currently broken on `x86_64-linux` due to `playwright-webkit`, while `aider-chat-full` is broken due to `python3Packages.plotly` (see #418321).

https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.aider-chat-full.x86_64-linux
