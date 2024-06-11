From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging-next] electron: fix build
Date: Tue, 11 Jun 2024 10:33:43 +0000
Message-ID: <318857.c2160402568@nixpkgs.nixlore.dev>
In-Reply-To: <318857@nixpkgs.nixlore.dev>
References: <318857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318857#issuecomment-2160402568
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think there is a stray `pkgsBuildTarget` in `chromium/default.nix` now:

Looks like it's been stray since 5f3c644b1ad7b73de1888177cea86b44513fb670.  I'll remove it.
