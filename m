From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2: Fix cross compiling
Date: Wed, 08 Nov 2023 15:38:15 +0000
Message-ID: <266247.c1802143450@nixpkgs.nixlore.dev>
In-Reply-To: <266247@nixpkgs.nixlore.dev>
References: <266247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266247#issuecomment-1802143450
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails for me with
`edk2-aarch64-unknown-linux-gnu> /nix/store/lf0wpjrj8yx4gsmw2s3xfl58ixmqk8qa-bash-5.2-p15/bin/bash: line 1: Pccts/antlr/antlr: cannot executebinary file: Exec format error`
because I don't have binfmt enabled, please check if it can be fixed, if not then make the commit message `fix binfmt cross compiling`

fedora's patches and build definion could be useful https://src.fedoraproject.org/rpms/edk2/tree/rawhide
