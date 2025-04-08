From: "no-mood" <no-mood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [DRAFT] vscode-extensions.github.copilot-chat: updated for compatibility with vscode >=1.99
Date: Tue, 08 Apr 2025 22:20:33 +0000
Message-ID: <397053.c2787783259@nixpkgs.nixlore.dev>
In-Reply-To: <397053@nixpkgs.nixlore.dev>
References: <397053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397053#issuecomment-2787783259
X-GitHub-Login: no-mood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reopening since I'm not sure how to proceed.
After checking with a friend (on Arch), I installed version 0.26.2. I'm not sure if it's the latest one compatible with VSCode 1.99, since `nix run nixpkgs#vsce -- show github.copilot-chat --json` lists many compatible versions, but they don’t actually work because they are intended for VSCode Insider.

The version I’m currently using is:
```
version = "0.26.2";
hash = "sha256-TgfzaX+CPUYST6+JG4RGcUl3e8G2lev3iJOXDPNpBuQ=";
```
Could you let me know how I should proceed so I can properly fix this PR?
Thank you!

PS. Should I tag @Laurent2916 ?
