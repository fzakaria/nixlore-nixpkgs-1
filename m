From: "jayay" <jayay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.aarch64-multiplatform.samba
Date: Sat, 23 Nov 2024 06:41:30 +0000
Message-ID: <354261.c2495369166@nixpkgs.nixlore.dev>
In-Reply-To: <354261@nixpkgs.nixlore.dev>
References: <354261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354261#issuecomment-2495369166
X-GitHub-Login: jayay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this. I'm on Fedora aarch64 and trying to cross-compile NixOS for riscv64. It seems that the host Python is wired into the build output.
