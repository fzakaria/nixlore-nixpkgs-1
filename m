From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swayfx-unwrapped: backport fix to support updated libinput
Date: Thu, 23 Jan 2025 19:42:30 +0000
Message-ID: <376189.c2610868452@nixpkgs.nixlore.dev>
In-Reply-To: <376189@nixpkgs.nixlore.dev>
References: <376189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376189#issuecomment-2610868452
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not at a machine atm, I was just reading the code lol. I'm not familiar with why the first change was made, so my approval isn't including that.

Ah, entirely fair. I previously got `trace: evaluation warning: Module argument 'nodes.machine.config' is deprecated. Use 'nodes.machine' instead.` and figured i'd patch that warning while already here.
