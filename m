From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.gfortran
Date: Sun, 16 Feb 2025 04:53:36 +0000
Message-ID: <374950.c2661245114@nixpkgs.nixlore.dev>
In-Reply-To: <374950@nixpkgs.nixlore.dev>
References: <374950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374950#issuecomment-2661245114
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To dig further, this issue is caused in `pkgsLLVM.pkgsBuildTarget.gfortran.cc`. It seems the issue is at stage 1 with libcody being configured.
