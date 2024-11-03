From: "felixscheinost" <felixscheinost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: add `hostPkgs`
Date: Sun, 03 Nov 2024 09:34:45 +0000
Message-ID: <352946.rc1826940407@nixpkgs.nixlore.dev>
In-Reply-To: <352946.rc1826663825@nixpkgs.nixlore.dev>
References: <352946@nixpkgs.nixlore.dev> <352946.rc1826663825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352946#discussion_r1826940407
X-GitHub-Login: felixscheinost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix

Oh wow, @Artturin thank you so much! What wizardry is that 😄 On your branch I can evaluate `qemu_kvm` but the build fails. I'm investigating that.
