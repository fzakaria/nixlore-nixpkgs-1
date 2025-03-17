From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildVscodeExtension: support `finalAttrs` through `lib.extendMkDerivation`
Date: Mon, 17 Mar 2025 08:29:47 +0000
Message-ID: <390180.c2728572191@nixpkgs.nixlore.dev>
In-Reply-To: <390180@nixpkgs.nixlore.dev>
References: <390180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390180#issuecomment-2728572191
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 390180`
> ### `aarch64-darwin`
> ❌ 2 packages failed to build:
> 
>     * vscode-extensions.devsense.phptools-vscode
> 
>     * vscode-extensions.reditorsupport.r
> 
> 
> ✅ 418 packages built:

I can successfully build these 2 extensions, I guess the issue is not related to this PR.
