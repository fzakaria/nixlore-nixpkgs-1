From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jetbrains.idea-community
Date: Sun, 22 Dec 2024 23:32:35 +0000
Message-ID: <367486.c2558647495@nixpkgs.nixlore.dev>
In-Reply-To: <367486@nixpkgs.nixlore.dev>
References: <367486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367486#issuecomment-2558647495
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm definitely not the maintainer of this, pinging @edwtjo @gytis-ivaskevicius @steinybot @AnatolyPopov @tymscar instead :)
```
❯ nix repl -f '<nixpkgs>'
Nix 2.24.9
Type :? for help.
Loading installable ''...
Added 22946 variables.
nix-repl> map (m: m.github) jetbrains.idea-community.meta.maintainers
[
  "edwtjo"
  "gytis-ivaskevicius"
  "steinybot"
  "AnatolyPopov"
  "tymscar"
]
```
