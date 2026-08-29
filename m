From: "ronnychevalier" <ronnychevalier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: immich should not check for new versions
Date: Sat, 29 Aug 2026 10:40:29 +0000
Message-ID: <352230.c5461855256@nixpkgs.nixlore.dev>
In-Reply-To: <352230@nixpkgs.nixlore.dev>
References: <352230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352230#issuecomment-5461855256
X-GitHub-Login: ronnychevalier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's still not disabled by default.

Maybe I'm missing something, but on NixOS 26.05 [`newVersionCheck` is set to `false` by default](https://github.com/NixOS/nixpkgs/blob/nixos-26.05/nixos/modules/services/web-apps/immich.nix#L179). 

I also checked on my system while I do not set it explicitly to `false` in my config, the config generated contains:

```json
   "newVersionCheck": {
     "enabled": false
   },
```
