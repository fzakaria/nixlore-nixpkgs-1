From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpc-qt: 23.02 -> 23.12
Date: Sun, 14 Jan 2024 14:38:01 +0000
Message-ID: <280943.c1890970435@nixpkgs.nixlore.dev>
In-Reply-To: <280943@nixpkgs.nixlore.dev>
References: <280943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280943#issuecomment-1890970435
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building is failing with the error message:
```
/nix/store/9vafkkic27k7m4934fpawl6yip3a6k4h-bash-5.2-p21/bin/bash: line 1: /nix/store/k5mav3nynvd2jzyv9rdvaky1ifpp0a5f-qtbase-6.6.1/bin/lrelease: No such file or directory
```

`lrelease` is provided by `qttools`, but the build system is telling it is in `qtbase`.

Any help in fixing this issue is welcome.
