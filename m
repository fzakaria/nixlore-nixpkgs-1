From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable kernel config option CONFIG_BCACHEFS_POSIX_ACL by default in kernels where bcachefs is available
Date: Sun, 14 Apr 2024 23:15:25 +0000
Message-ID: <304114.c2054216285@nixpkgs.nixlore.dev>
In-Reply-To: <304114@nixpkgs.nixlore.dev>
References: <304114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304114#issuecomment-2054216285
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was fixed on unstable in https://github.com/NixOS/nixpkgs/pull/268394

```
› zgrep BCACHEFS /proc/config.gz
CONFIG_BCACHEFS_FS=m
CONFIG_BCACHEFS_QUOTA=y
# CONFIG_BCACHEFS_ERASURE_CODING is not set
CONFIG_BCACHEFS_POSIX_ACL=y
# CONFIG_BCACHEFS_DEBUG is not set
# CONFIG_BCACHEFS_TESTS is not set
# CONFIG_BCACHEFS_LOCK_TIME_STATS is not set
# CONFIG_BCACHEFS_NO_LATENCY_ACCT is not set
CONFIG_BCACHEFS_SIX_OPTIMISTIC_SPIN=y
```
