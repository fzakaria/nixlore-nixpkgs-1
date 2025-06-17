From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GCC: document & refactor patches
Date: Tue, 17 Jun 2025 12:36:05 +0000
Message-ID: <413617.c2980209297@nixpkgs.nixlore.dev>
In-Reply-To: <413617@nixpkgs.nixlore.dev>
References: <413617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413617#issuecomment-2980209297
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This will cause a mass-rebuild due to some patches which used to be paths becoming derivations.

I think you only change derivation for non-default `gcc`. Should not bee too large a rebuild.
