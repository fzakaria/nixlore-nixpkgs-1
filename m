From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] adaptivecpp: init at 24.06.0
Date: Wed, 11 Dec 2024 13:28:21 +0000
Message-ID: <360893.c2535993283@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893#issuecomment-2535993283
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gonna have wait for ofBorg to run through I guess

Do you by chance have the [`/opt/rocm` workaround/hack from the wiki](https://wiki.nixos.org/wiki/AMD_GPU#HIP) configured? I do, and after removing it, the Makefile fails too. But unlike CMake, just adding `ROCM_INSTALL_DIR := /nix/store/...-clr-6.0.2/` instantly fixes it. Not even any merged rocm, wrapper, etc. required.
