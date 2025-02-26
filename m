From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucash: fix build against icu 76
Date: Wed, 26 Feb 2025 15:56:22 +0000
Message-ID: <385168.r2645018175@nixpkgs.nixlore.dev>
In-Reply-To: <385168@nixpkgs.nixlore.dev>
References: <385168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385168#pullrequestreview-2645018175
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds
```
$ nix build github:ryand56/nixpkgs/b826306133eaaf114540f3175fe85b883170c42d#gnucash

$ echo $?
0
```

Reviewed-by: daniel-fahey <daniel-fahey@users.noreply.github.com>
