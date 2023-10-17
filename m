From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erofs-utils: fix filesystem corruption issues
Date: Tue, 17 Oct 2023 16:39:08 +0000
Message-ID: <261661.c1766787027@nixpkgs.nixlore.dev>
In-Reply-To: <261661@nixpkgs.nixlore.dev>
References: <261661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261661#issuecomment-1766787027
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does still not fully work for me with an `nix-store --optimize`'d  store, compared to 1.6.
nixosTests.gitlab fails on aarch64-linux:

https://termbin.com/d4gk
