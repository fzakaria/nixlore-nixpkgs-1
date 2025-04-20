From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix stage1 gettext build (with gcc14)
Date: Sun, 20 Apr 2025 15:23:57 +0000
Message-ID: <399694.c2817221014@nixpkgs.nixlore.dev>
In-Reply-To: <399694@nixpkgs.nixlore.dev>
References: <399694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399694#issuecomment-2817221014
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossComputerGuy I would like to know your opinion on this as you are also release manager of 25.05. An alternative to this I could think of is adding `-Wno-incompatible-pointer-types` to stage0 cc wrapper so we don't have to rebuild the world to add loongarch64 bootstrap tarball before 25.05 release. But that doesn't feel correct, it's only not triggered incorrectly, so the problem is hidden in bootstrap stages.
