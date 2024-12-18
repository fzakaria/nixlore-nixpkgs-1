From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-oracle: init at 22
Date: Wed, 18 Dec 2024 16:49:41 +0000
Message-ID: <321026.rc1890551055@nixpkgs.nixlore.dev>
In-Reply-To: <321026.rc1890295092@nixpkgs.nixlore.dev>
References: <321026@nixpkgs.nixlore.dev> <321026.rc1890295092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321026#discussion_r1890551055
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/buildGraalvm.nix b/pkgs/development/compilers/graalvm/buildGraalvm.nix

Just compare this file with the one from `master`: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix.

It is pretty clear that something went wrong. Probably because you moved the file before the changes.
