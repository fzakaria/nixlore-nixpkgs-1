From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.xlib: change nose to pynose
Date: Mon, 08 Jul 2024 12:25:48 +0000
Message-ID: <325179.r2163148507@nixpkgs.nixlore.dev>
In-Reply-To: <325179@nixpkgs.nixlore.dev>
References: <325179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325179#pullrequestreview-2163148507
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can confirm this fixes `neofetch` for me. Some other package I have installed still causes `nixos-rebuild build` to fail with

```
error: nose-1.3.7 not supported for interpreter python3.12
```

so I'm guessing a similar fix is needed somewhere else too.

Reviewed-by: aij <aij@users.noreply.github.com>
