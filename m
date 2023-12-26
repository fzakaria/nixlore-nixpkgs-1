From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam games fail to launch
Date: Tue, 26 Dec 2023 13:53:35 +0000
Message-ID: <276755.c1869561660@nixpkgs.nixlore.dev>
In-Reply-To: <276755@nixpkgs.nixlore.dev>
References: <276755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276755#issuecomment-1869561660
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! After the update my games also stopped working and if I launch Steam through the terminal, the following error pops up:
`x86_64-linux-gnu-capsule-capture-libs: warning: Dependencies of libnvidia-pkcs11.so.545.29.06 not found, ignoring: Missing dependencies: Could not find "libcrypto.so.1.1" in LD_LIBRARY_PATH`
I think it's related to #273064
