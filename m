From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Move in-tree kernel modules to separate derivation output
Date: Tue, 26 Aug 2025 15:01:34 +0000
Message-ID: <423933.c3224551130@nixpkgs.nixlore.dev>
In-Reply-To: <423933@nixpkgs.nixlore.dev>
References: <423933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423933#issuecomment-3224551130
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI, this broke `nixosTests.systemd-boot.no-bootspec`, since the `synthesize` command of the `bootspec` package expects to find `$toplevel/kernel-modules/bzImage`. It should probably look at `$toplevel/kernel` instead, but that will require patching bootspec.

Fix in #437139
