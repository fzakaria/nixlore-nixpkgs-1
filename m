From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gradle:_8.8_=E2=86=92_8.10?=
Date: Sun, 21 Jul 2024 08:12:37 +0000
Message-ID: <327853.c2241521534@nixpkgs.nixlore.dev>
In-Reply-To: <327853@nixpkgs.nixlore.dev>
References: <327853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327853#issuecomment-2241521534
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing `init` from [here](https://github.com/NixOS/nixpkgs/blob/ee26f6ec9babb6062b22815298c100b43c7e1786/pkgs/tools/security/ghidra/build.nix#L133) should fix the issue. [From a comment on upstream issue](https://github.com/NationalSecurityAgency/ghidra/issues/6724#issuecomment-2231850966)
