From: "eflanagan0" <eflanagan0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: lowercase npm name
Date: Fri, 29 Mar 2024 15:29:54 +0000
Message-ID: <300019.c2027388055@nixpkgs.nixlore.dev>
In-Reply-To: <300019@nixpkgs.nixlore.dev>
References: <300019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300019#issuecomment-2027388055
X-GitHub-Login: eflanagan0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a NixOS machine, I verified my changes look as expected by running the documentation development preview with:
```
cd doc
nix-shell
devmode
```
Then, I navigated to <http://127.0.0.1:8080/share/doc/nixpkgs/manual.html#language-javascript>
