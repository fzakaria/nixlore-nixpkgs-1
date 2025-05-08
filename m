From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: name and consolidate use of fixups pattern
Date: Thu, 08 May 2025 15:49:07 +0000
Message-ID: <404973.rc2079996502@nixpkgs.nixlore.dev>
In-Reply-To: <404973.rc2079986173@nixpkgs.nixlore.dev>
References: <404973@nixpkgs.nixlore.dev> <404973.rc2079986173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404973#discussion_r2079996502
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/multiplex.nix b/pkgs/development/cuda-modules/generic-builders/multiplex.nix

It is partially a result of https://github.com/NixOS/nixpkgs/pull/404686 in the sense that now we add elements of `packages/` to the package set unconditionally (which is more consistent than filtering imo). I'ma just mark it unsupported
