From: "jcstryker" <jcstryker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] void-editor: init at 1.9.30001
Date: Mon, 12 May 2025 00:53:25 +0000
Message-ID: <398996.c2870428939@nixpkgs.nixlore.dev>
In-Reply-To: <398996@nixpkgs.nixlore.dev>
References: <398996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398996#issuecomment-2870428939
X-GitHub-Login: jcstryker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also looks like there may be build collisions w/ vscodium
```
last 1 log lines:
       > error: collision between `/nix/store/xxx-void-editor-1.99.30001/lib/vscode/resources/app/resources/linux/code.png' and `/nix/store/xxx-vscodium-1.99.32846/lib/vscode/resources/app/resources/linux/code.png'
```
