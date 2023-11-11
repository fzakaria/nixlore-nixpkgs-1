From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam: fix pam_unix autohentication failures when ran as user
Date: Sat, 11 Nov 2023 10:04:15 +0000
Message-ID: <266828.c1806771409@nixpkgs.nixlore.dev>
In-Reply-To: <266828@nixpkgs.nixlore.dev>
References: <266828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266828#issuecomment-1806771409
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: this is a rebuild of all of `linux`:
```
$ ./maintainers/scripts/rebuild-amount.sh HEAD^
Estimating rebuild amount by counting changed Hydra jobs (parallel=unset).
      1 pkgs-lib-tests
      2 x86_64-darwin
  47413 x86_64-linux
```
