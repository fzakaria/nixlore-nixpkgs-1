From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper-bridge-manager: 0.12.2 -> 0.13.0
Date: Mon, 16 Dec 2024 04:48:41 +0000
Message-ID: <365352.c2544589703@nixpkgs.nixlore.dev>
In-Reply-To: <365352@nixpkgs.nixlore.dev>
References: <365352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365352#issuecomment-2544589703
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working for me:

```
❯ nix run "github:nixos/nixpkgs/eb2c93bdcb7feec3a7acf98bb89ec423343f88c9#beeper-bridge-manager" -- --version
bbctl version v0.13.0+dev.unknown
```

@NixOS/nixpkgs-merge-bot merge
