From: "WhiteBlackGoose" <WhiteBlackGoose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tuxedo-keyboard: fix compilation for kernel 6.10 and 6.11
Date: Wed, 30 Oct 2024 23:09:25 +0000
Message-ID: <336633.c2448639754@nixpkgs.nixlore.dev>
In-Reply-To: <336633@nixpkgs.nixlore.dev>
References: <336633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336633#issuecomment-2448639754
X-GitHub-Login: WhiteBlackGoose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setting it directly to your fork worked though:
```nix
    nixpkgs = {
      type = "github";
      owner = "Keksgesicht";
      repo = "nixpkgs";
      ref = "master";
      rev = "8972df5e5ace61612feec3d88b8d768b041dc664";
    };

```
