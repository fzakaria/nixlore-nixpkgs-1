From: "PauKaifler" <PauKaifler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typespec: 0.64.0 -> 1.1.0
Date: Thu, 12 Jun 2025 18:42:32 +0000
Message-ID: <416124.c2967830492@nixpkgs.nixlore.dev>
In-Reply-To: <416124@nixpkgs.nixlore.dev>
References: <416124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416124#issuecomment-2967830492
X-GitHub-Login: PauKaifler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> ```
> [...]
>  ⋮          WARN  GET https://registry.npmjs.org/@jridgewell/trace-mapping/-/trace-mapping-0.3.25.tgz error (ERR_PNPM_FETCH_503). Will retry in 1 minut…
> [...]
> ```

I think this problem is caused by temporary issues on NPM's side.[^1]
I had already run `nixpkgs-review` earlier today and it worked fine; I just forgot to check the box on the PR.

[^1]: https://status.npmjs.org/incidents/dn5mcp85737y
