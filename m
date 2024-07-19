From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Sourcing setup hook *default hook*` spam in writers/trivial builders
Date: Fri, 19 Jul 2024 16:27:23 +0000
Message-ID: <328229.c2239554095@nixpkgs.nixlore.dev>
In-Reply-To: <328229@nixpkgs.nixlore.dev>
References: <328229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328229#issuecomment-2239554095
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling hook logging for trivial builds sounds reasonable to me, though it does raise the question of [why there are so many specific-use default hooks in the first place](https://github.com/NixOS/nixpkgs/issues/295044).

The `env*` hooks are also disproportionally numerous and probably also good candidates for summarization.
