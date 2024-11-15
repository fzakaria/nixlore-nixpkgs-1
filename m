From: "wattmto" <wattmto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macskk: init at 1.4.1
Date: Fri, 15 Nov 2024 05:32:56 +0000
Message-ID: <355636.c2477995895@nixpkgs.nixlore.dev>
In-Reply-To: <355636@nixpkgs.nixlore.dev>
References: <355636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355636#issuecomment-2477995895
X-GitHub-Login: wattmto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I forgot to reply. undmg does not support the .dmg file released by upstream, because the dmg has APFS in it and undmg seems only supports HFS.

```
nix run nixpkgs#undmg -- macSKK-1.4.1.dmg
error: only HFS file systems are supported.
```
