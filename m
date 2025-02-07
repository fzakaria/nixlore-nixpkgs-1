From: "347Online" <347Online@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] WIP Add teamtalk5
Date: Fri, 07 Feb 2025 09:51:30 +0000
Message-ID: <376817.c2642454050@nixpkgs.nixlore.dev>
In-Reply-To: <376817@nixpkgs.nixlore.dev>
References: <376817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376817#issuecomment-2642454050
X-GitHub-Login: 347Online
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so I've been able to get it to run on NixOS, but only with `nix develop`

If I try to run the binary normally I still get

```
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

zsh: IOT instruction (core dumped)  nix run .\#teamtalk5 --impure
```
(Impure because this is an unfree package)

I've tried every possible permutation I could come up with from digging around to pass args to wrapQtAppsHook, any advice would be greatly appreciated
