From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc,cargo: 1.74.1 -> 1.75.0
Date: Fri, 29 Dec 2023 16:42:37 +0000
Message-ID: <277550.c1872211004@nixpkgs.nixlore.dev>
In-Reply-To: <277550@nixpkgs.nixlore.dev>
References: <277550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277550#issuecomment-1872211004
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @flokli well, once again, the CI error is related to a flakey Nix tests failure:
```
error: 1 dependencies of derivation '/nix/store/scrz02fzrcqm4qrqkl7h3mr82hgz3nl8-nixpkgs-lib-tests-nix-2.3.17.drv' failed to build
```

So unrelated. :/

@ofborg build
