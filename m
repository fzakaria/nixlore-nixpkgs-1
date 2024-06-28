From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabby-terminal: init at 1.0.207
Date: Fri, 28 Jun 2024 01:46:27 +0000
Message-ID: <303924.c2195953689@nixpkgs.nixlore.dev>
In-Reply-To: <303924@nixpkgs.nixlore.dev>
References: <303924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303924#issuecomment-2195953689
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Besides the feedback above, this doesn't run as-is:

```
result/bin/tabby: line 3: /nix/store/5j7s1cl4y7f6v57iyd998rm1dg828hym-tabby-terminal-1.0.207/opt/Tabby/.tabby-wrapped: cannot execute: required file not found
```
