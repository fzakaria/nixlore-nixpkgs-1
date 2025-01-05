From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-history-to-fish: fix runtime error via patch
Date: Sun, 05 Jan 2025 21:03:19 +0000
Message-ID: <371249.c2571750157@nixpkgs.nixlore.dev>
In-Reply-To: <371249@nixpkgs.nixlore.dev>
References: <371249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371249#issuecomment-2571750157
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, just re-read the relevant part of CONTRIBUTING.MD and noticed this: 
```
In the following cases, a .patch file should be added to Nixpkgs repository, instead of retrieved:

    solves problems unique to packaging in Nixpkgs
    is already proposed upstream but not merged yet
    cannot be fetched easily
    has a high chance to disappear in the future due to unstable or unreliable URLs
```
I'll make a quick change to add the `.patch` file instead of using `fetchpatch`.
