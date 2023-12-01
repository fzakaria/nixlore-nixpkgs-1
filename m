From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snowmachine: 1.0.1 -> 2.0.1
Date: Fri, 01 Dec 2023 04:39:28 +0000
Message-ID: <271347.c1835447029@nixpkgs.nixlore.dev>
In-Reply-To: <271347@nixpkgs.nixlore.dev>
References: <271347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271347#issuecomment-1835447029
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `fetchPypi` wasn't part of python3 packages so I had to pull it in separately

```
nix-repl> python3Packages.fetchPypi
{ __functionArgs = { ... }; __functor = «lambda @ /home/kirillvr/nixpkgs/lib/trivial.nix:430:19»
```

I think something is not right with nixpkgs-review ( and pkgs/by-name), because it builds using nix-build, but fetchPypi from pkgs is also good
