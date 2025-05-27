From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-coreutils: 0.0.30 -> 0.1.0
Date: Tue, 27 May 2025 10:24:51 +0000
Message-ID: <410674.c2911996814@nixpkgs.nixlore.dev>
In-Reply-To: <410674@nixpkgs.nixlore.dev>
References: <410674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410674#issuecomment-2911996814
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we actually need to patch the makefile, since upstream tries to determine whether we want selinux from the build machine, but that's not what we want. I added now a commit with a patch, but I'm not sure whether upstream will accept it.
