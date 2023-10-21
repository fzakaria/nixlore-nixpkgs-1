From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.timm: 0.9.7 -> 0.9.8
Date: Sat, 21 Oct 2023 21:07:32 +0000
Message-ID: <262610.c1773921522@nixpkgs.nixlore.dev>
In-Reply-To: <262610@nixpkgs.nixlore.dev>
References: <262610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262610#issuecomment-1773921522
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
$ weijia@server ~/D/nixpkgs (master)> git checkout staging-next
$ weijia@server ~/D/nixpkgs (staging-next)> nix repl --file .
Welcome to Nix 2.17.0. Type :? for help.

Loading installable ''...
Added 19494 variables.
nix-repl> python310Packages.timm.version
"0.9.7"
```
