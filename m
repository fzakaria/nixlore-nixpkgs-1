From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Sat, 30 Mar 2024 23:24:17 +0000
Message-ID: <298388.rc1545510480@nixpkgs.nixlore.dev>
In-Reply-To: <298388.patch.c3848d59c950@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev> <298388.patch.c3848d59c950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#discussion_r1545510480
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/rocblas/default.nix b/pkgs/development/rocm-modules/6/rocblas/default.nix

Please elaborate a bit to explain the changes in this file.

Why is it not necessary anymore to call the tensile build separately for each GPU generation and merge the results?
Is this related to the ISA compatibility changes or is it just a nice refactor?
