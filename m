From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: remove `multiArch=false` and wrong usage of `extraPkgs`
Date: Wed, 24 Apr 2024 22:15:30 +0000
Message-ID: <279260.c2075943293@nixpkgs.nixlore.dev>
In-Reply-To: <279260@nixpkgs.nixlore.dev>
References: <279260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279260#issuecomment-2075943293
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess I should make a separate commit for that. Or an entirely different PR.

Certainly a separate commit.

It fits the theme of outdated pattern/convention cleanup surrounding buildFHSEnv of this PR and is related, so I wouldn't mind having it in here.

> accidentally use the top-level input.

Oh man, time for https://github.com/NixOS/rfcs/pull/110...
