From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] expat: apply patch CVE-2024-28757
Date: Thu, 28 Mar 2024 22:54:01 +0000
Message-ID: <299306.c2026273632@nixpkgs.nixlore.dev>
In-Reply-To: <299306@nixpkgs.nixlore.dev>
References: <299306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299306#issuecomment-2026273632
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built `expat.tests` (apart from hexpat - too big) on macos 12 x86_64 & nixos x86_64 successfully. Built `pkgsStatic`, `pkgsMusl`, `pkgsCross.aarch64-multiplatform`, `pkgsi686Linux` variants.
