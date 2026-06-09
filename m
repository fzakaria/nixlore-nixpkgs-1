From: "Johan-Mi" <Johan-Mi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: prismlauncher-offline
Date: Tue, 09 Jun 2026 10:55:06 +0000
Message-ID: <377969.c4659034717@nixpkgs.nixlore.dev>
In-Reply-To: <377969@nixpkgs.nixlore.dev>
References: <377969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377969#issuecomment-4659034717
X-GitHub-Login: Johan-Mi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hope I'm not necro'ing. I personally see no issue with the terminology, but I still don't see much point in packaging this.
> 
> If this launcher is so near-identical, what's the purpose of packaging it when `overrideAttrs` can do the same job, easily. The only purpose it could remotely serve is to waste space on the repo, and the cache servers.

Right now I'm wasting CPU time compiling the patched version. Surely the way to waste the least amount of resources would be to only package it *with* the patch?
