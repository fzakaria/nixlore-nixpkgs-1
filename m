From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openmpi: fix wrapperData on darwin platform
Date: Sun, 16 Mar 2025 07:45:18 +0000
Message-ID: <389036.c2727246516@nixpkgs.nixlore.dev>
In-Reply-To: <389036@nixpkgs.nixlore.dev>
References: <389036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389036#issuecomment-2727246516
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wait, indeed I missed the comment that states that on Nix' community's `aarch64-darwin` builder, the following, on branch `master` also fails:

```
nix build -Lf. --keep-going --rebuild python31{2,3}Packages.mapclassify
```

Hence, the failure presented above is still very interesting, but should not be considered as a regression due to this PR.
