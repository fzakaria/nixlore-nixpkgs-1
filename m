From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] snakemake: 8.29.2 -> 9.1.10
Date: Wed, 16 Apr 2025 01:34:44 +0000
Message-ID: <398494.c2807954989@nixpkgs.nixlore.dev>
In-Reply-To: <398494@nixpkgs.nixlore.dev>
References: <398494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398494#issuecomment-2807954989
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 398494` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  16 packages failed to build:

- snakemake (python312Packages.snakemake)
- python312Packages.snakemake-storage-plugin-s3
- python312Packages.snakemake-storage-plugin-s3.dist
- python312Packages.snakemake-storage-plugin-xrootd
- python312Packages.snakemake-storage-plugin-xrootd.dist
- snakemake.dist (python312Packages.snakemake.dist)
- python313Packages.snakemake
- python313Packages.snakemake-interface-storage-plugins
- python313Packages.snakemake-interface-storage-plugins.dist
- python313Packages.snakemake-storage-plugin-fs
- python313Packages.snakemake-storage-plugin-fs.dist
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.snakemake-storage-plugin-s3.dist
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.snakemake-storage-plugin-xrootd.dist
- python313Packages.snakemake.dist

  8 packages built:

- python312Packages.snakemake-interface-logger-plugins
- python312Packages.snakemake-interface-logger-plugins.dist
- python312Packages.snakemake-interface-storage-plugins
- python312Packages.snakemake-interface-storage-plugins.dist
- python312Packages.snakemake-storage-plugin-fs
- python312Packages.snakemake-storage-plugin-fs.dist
- python313Packages.snakemake-interface-logger-plugins
- python313Packages.snakemake-interface-logger-plugins.dist
