From: "rennsax" <rennsax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: add support for experimental jit compilation
Date: Thu, 08 May 2025 03:03:08 +0000
Message-ID: <348786.c2861477305@nixpkgs.nixlore.dev>
In-Reply-To: <348786@nixpkgs.nixlore.dev>
References: <348786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348786#issuecomment-2861477305
X-GitHub-Login: rennsax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch is backported (https://github.com/python/cpython/pull/131749). So `configureFlags = prev.configureFlags ++ [ "--enable-experimental-jit=yes-off" ];` and adding LLVM to `nativeBuildInputs` should just work.
