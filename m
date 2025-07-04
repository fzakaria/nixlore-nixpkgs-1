From: "keegancsmith" <keegancsmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amp-cli: fix entry point
Date: Fri, 04 Jul 2025 07:49:49 +0000
Message-ID: <422075.r2985977304@nixpkgs.nixlore.dev>
In-Reply-To: <422075@nixpkgs.nixlore.dev>
References: <422075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422075#pullrequestreview-2985977304
X-GitHub-Login: keegancsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It wasn't broken in nixpkgs was it? If it was the tests should of failed + my manual testing. It only breaks after bumping the version? Otherwise I need to work out whats going wrong here with the tests.

Either way I tested locally and it works. Thanks!

```
keegan in 🌐 habitat in nixpkgs on  amp-cli-fix took 5s
❯ NIXPKGS_ALLOW_UNFREE=1 nix-build -A amp-cli
...snip

keegan in 🌐 habitat in nixpkgs on  amp-cli-fix took 8s
❯ ./result/bin/amp --version
0.0.1751544357-g213afc (released 2025-07-03T12:13:05.618Z)

keegan in 🌐 habitat in nixpkgs on  amp-cli-fix
❯ ./result/bin/amp
Type \ followed by Enter to insert newlines, or use Shift+Enter in supported terminals.
Interrupt the agent with Ctrl+C, exit with Ctrl+D.

No AGENT.md file found. Would you like me to create one for this codebase? (Y)es/(n)o n

> hello world

Hello! I'm Amp, ready to help with your software engineering tasks.

>
```

Reviewed-by: keegancsmith <keegancsmith@users.noreply.github.com>
