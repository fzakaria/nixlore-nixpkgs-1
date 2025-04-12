From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: --add-flags arguments now properly escaped
Date: Sat, 12 Apr 2025 13:43:39 +0000
Message-ID: <397604.c2798837358@nixpkgs.nixlore.dev>
In-Reply-To: <397604@nixpkgs.nixlore.dev>
References: <397604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397604#issuecomment-2798837358
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WAY BETTER

```bash
    eval "before=($1)"
    eval "after=($2)"
```

It is no longer the most cursed bash thing I have ever seen in my life.

Im happy enough with it. It should work in all the same places the old one did in terms of mac vs linux stdenvs, and it no longer looks absolutely crazy, and it gets rid of all the shellchecks, even the ones there before
