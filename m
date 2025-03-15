From: "siddharth-narayan" <siddharth-narayan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl_quantum: init at 3.3.2
Date: Sat, 15 Mar 2025 17:44:00 +0000
Message-ID: <364167.c2726830157@nixpkgs.nixlore.dev>
In-Reply-To: <364167@nixpkgs.nixlore.dev>
References: <364167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364167#issuecomment-2726830157
X-GitHub-Login: siddharth-narayan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps a way to configure openssl similar to the way different BLAS/LAPACK implementations are selected would be a good way to go about it?

Reading over it, this implementation seems similar: somebody can use ``openssl.override { proivders = []; }`` with their own packages, similar to how someone can use ```lapack.override { lapackProvider = ... }```

The only issue I have is with the handling of the config, which is not the nicest way to handle the config, but because it's a nonstandard format I don't see a better way.
