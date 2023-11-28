From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Tue, 28 Nov 2023 00:49:34 +0000
Message-ID: <269356.rc1406946499@nixpkgs.nixlore.dev>
In-Reply-To: <269356.r1751687080@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev> <269356.r1751687080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#discussion_r1406946499
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/flags.nix b/pkgs/development/compilers/cudatoolkit/flags.nix

This is a fix for `cudaPackages_10.cudaFlags`
