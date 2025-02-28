From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.bmewburn.vscode-intelephense-client: 1.12.5 -> 1.14.1
Date: Fri, 28 Feb 2025 19:55:25 +0000
Message-ID: <385877.c2691440541@nixpkgs.nixlore.dev>
In-Reply-To: <385877@nixpkgs.nixlore.dev>
References: <385877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385877#issuecomment-2691440541
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just check with a script of my own (https://github.com/NixOS/nixpkgs/pull/384899#issuecomment-2683264488) and it looks good.

```
❯ ./ext.sh bmewburn.vscode-intelephense-client
102 extension version(s) found for bmewburn.vscode-intelephense-client
102 extension version(s) found after filtering for compatibility with VSCode 1.97.2
VSCode version: 1.97.2
Selected extension version: 1.14.1
❯
```

On another note, I think we should move this extension to its own directory to get it automatically updated by the bot.
