From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: enable frame pointers by default.
Date: Tue, 03 Jun 2025 08:58:40 +0000
Message-ID: <399014.c2934227621@nixpkgs.nixlore.dev>
In-Reply-To: <399014@nixpkgs.nixlore.dev>
References: <399014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399014#issuecomment-2934227621
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This likely broke native riscv64-linux

Hm, support appears to be merged 2y ago in https://github.com/gcc-mirror/gcc/commit/39663298b5934831a0125e12f113ebd83248c3be but I'm seeing a releases/gcc-15.1.0 tag. NixOS is at 14.2.

What would you suggest? Exclude riscv entirely for the leaf-pointer flag for now? Do some sort of `versionAtLeast stdenv.cc.version "15.1"`?
