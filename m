From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [Backport release-24.05] discord: format, update discord-canary and discord-ptb, refactor meta
Date: Sun, 13 Oct 2024 17:22:16 +0000
Message-ID: <348303.c2409057894@nixpkgs.nixlore.dev>
In-Reply-To: <348303@nixpkgs.nixlore.dev>
References: <348303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348303#issuecomment-2409057894
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I see this is the issue:
https://github.com/NixOS/nixpkgs/actions/runs/11315953157/job/31467734934?pr=348303#step:3:65
https://github.com/NixOS/nixpkgs/actions/runs/11315953157/job/31467734934?pr=348303#step:3:74

I think it's because https://github.com/NixOS/nixpkgs/pull/329658 didn't get backported?

Commit adding speechd-minimal: https://github.com/NixOS/nixpkgs/commit/8e7a0982431b8ad99070695221bdb2d317e08030
