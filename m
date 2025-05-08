From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: name and consolidate use of fixups pattern
Date: Thu, 08 May 2025 15:47:42 +0000
Message-ID: <404973.rc2079993494@nixpkgs.nixlore.dev>
In-Reply-To: <404973.rc2079986173@nixpkgs.nixlore.dev>
References: <404973@nixpkgs.nixlore.dev> <404973.rc2079986173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404973#discussion_r2079993494
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/multiplex.nix b/pkgs/development/cuda-modules/generic-builders/multiplex.nix

For a moment I thought it was a side effect of https://github.com/NixOS/nixpkgs/pull/404686/files#diff-ed90252d158338eb264d6c0ef99282d6b5a3d37f1ed84f63d2fc7a208d12a10c, but whatever the reason `cudnn-frontend` was already taking `cudaPackages` as the argument when it was introduced, instead of taking `cudnn ? null`
