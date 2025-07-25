From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lixPackageSets.git: 2.94.0-pre-20250704_362bfd827f52 -> 2.94.0-pre-20250711_ae00b1298353
Date: Fri, 25 Jul 2025 18:49:56 +0000
Message-ID: <424775.c3119976708@nixpkgs.nixlore.dev>
In-Reply-To: <424775@nixpkgs.nixlore.dev>
References: <424775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424775#issuecomment-3119976708
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some progress on the `__structuredAttrs` issue: apparently the difference that matters is that `NIX_CFLAGS_COMPILE=" -static"` no longer leaks. Still figuring out the best way to fix this.

I assume `env.NIX_CFLAGS_COMPILE = "-static";` would work, is that a dumb assumption?
