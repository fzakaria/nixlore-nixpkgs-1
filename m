From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wemeet: "undefined variable" on build attempt
Date: Thu, 03 Jul 2025 07:14:37 +0000
Message-ID: <421981.c3031148203@nixpkgs.nixlore.dev>
In-Reply-To: <421981@nixpkgs.nixlore.dev>
References: <421981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421981#issuecomment-3031148203
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the commit of your nixpkgs? This command works for me:

```bash
NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:NixOS/nixpkgs/25.05#wemeet
```
