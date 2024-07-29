From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Sourcing setup hook *default hook*` spam in writers/trivial builders
Date: Mon, 29 Jul 2024 01:36:21 +0000
Message-ID: <328229.c2254778304@nixpkgs.nixlore.dev>
In-Reply-To: <328229@nixpkgs.nixlore.dev>
References: <328229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328229#issuecomment-2254778304
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I propose we only enable this when `NIX_DEBUG` is set until a better solution is found. Causing this degree of log spam is not acceptable for mere "passive viewing" improvements IMHO.
