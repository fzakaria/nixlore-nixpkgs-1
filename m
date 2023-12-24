From: "CactiChameleon9" <CactiChameleon9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: 0.10.1 -> 0.10.3
Date: Sun, 24 Dec 2023 17:33:35 +0000
Message-ID: <274180.r1795610125@nixpkgs.nixlore.dev>
In-Reply-To: <274180@nixpkgs.nixlore.dev>
References: <274180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274180#pullrequestreview-1795610125
X-GitHub-Login: CactiChameleon9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems completely broken for me?

```
daniel@danielLaptop ~> logseq
Error launching app
Unable to find Electron app at /nix/store/zb3cs3g1027kdwgchn0qf7vdar7l74pw-logseq-0.10.2/share/logseq/resources/app

Cannot find module '/nix/store/zb3cs3g1027kdwgchn0qf7vdar7l74pw-logseq-0.10.2/share/logseq/resources/app'
Require stack:
- /nix/store/bs4z1qwgkvn8y4n2b0g4imkxfkqcgnpl-electron-unwrapped-27.1.3/libexec/electron/resources/default_app.asar/main.js
- 
```

I have `/nix/store/zb3cs3g1027kdwgchn0qf7vdar7l74pw-logseq-0.10.2/share/logseq/resources/app.asar.unpacked/node_modules/` existing but not the mentioned app folder
