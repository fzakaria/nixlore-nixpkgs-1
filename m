From: "rwxae" <rwxae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: introduce plugin infrastructure
Date: Wed, 20 May 2026 16:54:14 +0000
Message-ID: <424464.c4500658169@nixpkgs.nixlore.dev>
In-Reply-To: <424464@nixpkgs.nixlore.dev>
References: <424464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424464#issuecomment-4500658169
X-GitHub-Login: rwxae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest, I find these stateVersion checks a little bit frustrating.
I think it would be better to simply follow the Navidrome default behavior by setting the `Plugins.Enabled` to `true` by default.

```diff
- default = (builtins.length cfg.plugins) != 0;
+ default = true;
```
