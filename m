From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: GitButler
Date: Thu, 15 Feb 2024 20:39:01 +0000
Message-ID: <288567.c1947304638@nixpkgs.nixlore.dev>
In-Reply-To: <288567@nixpkgs.nixlore.dev>
References: <288567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288567#issuecomment-1947304638
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made https://github.com/NixOS/nixpkgs/pull/289131. Still draft. It does start the application, but clicking buttons results in problems on my system :sweat_smile:

For a quick run:

```
NIXPKGS_ALLOW_UNFREE=1 nix run --impure github:bobvanderlinden/nixpkgs/pr-gitbutler#gitbutler
```

---

Update: it's now mostly working. The signin/login still gives an error and it's still unclear why.

Also, I don't think I'll use gitbutler regularly atm, so it might be best if someone else wants to volunteer as maintainer of this package :sweat_smile:
