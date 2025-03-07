From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: 10.5.2 -> 10.6.1
Date: Fri, 07 Mar 2025 15:14:43 +0000
Message-ID: <387640.c2706707264@nixpkgs.nixlore.dev>
In-Reply-To: <387640@nixpkgs.nixlore.dev>
References: <387640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387640#issuecomment-2706707264
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `youtube-music` is failing after this bump, I've had similar errors when trying to use pnpm 10 for `n8n` but didn't have time to research it:
> 
> ```
> youtube-music> Installing dependencies 
> youtube-music>  ERR_PNPM_LOCKFILE_CONFIG_MISMATCH  Cannot proceed with the frozen installation. The current "patchedDependencies" configuration doesn't match the value found in the lockfile
> youtube-music>                                      
> youtube-music> Update your lockfile using "pnpm install --no-frozen-lockfile" 
> ```
> 
> ## `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review?rgh-link-date=2025-03-06T21%3A21%3A22Z).
> 
> Command: `nixpkgs-review pr 387640`
> ### `x86_64-linux`
> ❌ 1 package failed to build:
> 
> 
> ✅ 3 packages built:

It fixed on 10.6.1.
