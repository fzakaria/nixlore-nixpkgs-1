From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] 2023/12/02 major updates (python312Packages, pythonRuntimeDepsCheckHook)
Date: Mon, 11 Dec 2023 16:56:40 +0000
Message-ID: <271586.c1850481637@nixpkgs.nixlore.dev>
In-Reply-To: <271586@nixpkgs.nixlore.dev>
References: <271586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271586#issuecomment-1850481637
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My hydra has finally caught up again. Latest eval includes everything up to and including the yarl 1.9.3 bump.

https://shells.darmstadt.ccc.de/~hexa/81.html

Marking `nose` as disabled on `python312` removed a bit over 2000 jobs. I think the biggest chunk is due to scipy, fixed below.
