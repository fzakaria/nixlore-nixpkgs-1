From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] limine: reformat, update, build single arch
Date: Fri, 20 Sep 2024 07:58:39 +0000
Message-ID: <341087.c2363077575@nixpkgs.nixlore.dev>
In-Reply-To: <341087@nixpkgs.nixlore.dev>
References: <341087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341087#issuecomment-2363077575
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's because clang18Stdenv is an alias. Use the stdenv attribute of the llvmPackages you're using.

hmm, okay, I switched to clang18Stdenv because of https://github.com/NixOS/nixpkgs/pull/341087#issuecomment-2357120817
i'll do llvmPackages_18.stdenv instead
