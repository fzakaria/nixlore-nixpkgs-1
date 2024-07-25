From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.*: disable strictDeps
Date: Thu, 25 Jul 2024 05:33:20 +0000
Message-ID: <329822.c2249497368@nixpkgs.nixlore.dev>
In-Reply-To: <329822@nixpkgs.nixlore.dev>
References: <329822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329822#issuecomment-2249497368
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've just applied your patch on top of master and am building it now. I'll see what the failures are.

these are the other PRs which are fixing packages with strictDeps -- if you're just building everything with the fixed cmake you might need them too:
https://github.com/NixOS/nixpkgs/pull/324545
https://github.com/NixOS/nixpkgs/pull/324951
