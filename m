From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: allow building with ld.lld (for LTO)
Date: Fri, 04 Oct 2024 12:48:13 +0000
Message-ID: <344665.c2393632160@nixpkgs.nixlore.dev>
In-Reply-To: <344665@nixpkgs.nixlore.dev>
References: <344665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344665#issuecomment-2393632160
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even when building with a stdenv where ld is ld.lld and not binutils
ld, the build somehow picks up binutils ld for linking. This prevents
features from working that require ld.lld.

This sounds very strange — where does binutils ld even come from in an lld stdenv?
