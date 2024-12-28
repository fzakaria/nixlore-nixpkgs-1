From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 4.7.0.4312 -> 2024.8.5191
Date: Sat, 28 Dec 2024 10:49:29 +0000
Message-ID: <344875.c2564294441@nixpkgs.nixlore.dev>
In-Reply-To: <344875@nixpkgs.nixlore.dev>
References: <344875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344875#issuecomment-2564294441
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's great! Just noting that when I was trying this out, it looks like both PCOIP and DCV modes seem to use separate sub-processes and can independently fail once you get past the login screen, at connection time. AFAIK, the client doesn't know the protocol until you authenticate, as the protocol setting is Workspace-level.

Thanks for the detailed report, it's nice to build bridges between different Linux distribution and maintainers.

In the end, were you able to connect ? If you want to test it quickly, you can do:

```
NIXPKGS_ALLOW_UNFREE=1 nix run github:drupol/nixpkgs/push-lzxymsszkmmq#aws-workspaces -L --impure
```
