From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.libtorch-ffi: Fix the link to libtorch
Date: Sat, 18 Jan 2025 11:16:51 +0000
Message-ID: <367998.c2599676250@nixpkgs.nixlore.dev>
In-Reply-To: <367998@nixpkgs.nixlore.dev>
References: <367998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367998#issuecomment-2599676250
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sternenseemann The latest versions of hasktorch-0.2.1.2, libtorch-ffi-2.0.1.2, and libtorch-ffi-helper-2.0.0.1 support ghc9.8. https://github.com/hasktorch/hasktorch/pull/718/files

Yes, I saw that! I've made a note to remove the broken flag when we have that version. `hasktorch` can be used on the `haskell-updates` branch now via GHC 9.6: d5ca2c9b4dd67d7d549a1058ab4d93f77cef868c
