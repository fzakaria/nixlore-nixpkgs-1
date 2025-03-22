From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfsprogs: backport fix for 32-bit platforms
Date: Sat, 22 Mar 2025 15:25:20 +0000
Message-ID: <392052.c2745319844@nixpkgs.nixlore.dev>
In-Reply-To: <392052@nixpkgs.nixlore.dev>
References: <392052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392052#issuecomment-2745319844
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also needed for icu
```
        (prev.pkgs.fetchpatch {
          url = "https://web.git.kernel.org/pub/scm/fs/xfs/xfsprogs-dev.git/patch/" +
          "?id=0b3e7284c7fa20dd27f8a584f8db417d1d6fa27b";
          sha256 = "sha256-gAMst4zhUW90OXchY4Yu1P/VE9zBaeUkfBnMlgMVtTk=";
        }) 
```
