From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erofs-utils: fix filesystem corruption issues
Date: Tue, 17 Oct 2023 17:48:16 +0000
Message-ID: <261661.c1766888091@nixpkgs.nixlore.dev>
In-Reply-To: <261661@nixpkgs.nixlore.dev>
References: <261661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261661#issuecomment-1766888091
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If only I knew how to reliably reproduce it, or rather, why it happens on my machine. I have the rootfs and nix store on xfs, ran `nix-store --optimise` at some point, and am building nixosTests.gitlab. I also can't get it reverted to the working state on this machine.
