From: "wcarlsen" <wcarlsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd: 2.4.0 -> 2.5.0
Date: Sat, 01 Mar 2025 07:05:21 +0000
Message-ID: <384742.c2692026641@nixpkgs.nixlore.dev>
In-Reply-To: <384742@nixpkgs.nixlore.dev>
References: <384742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384742#issuecomment-2692026641
X-GitHub-Login: wcarlsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Flux is at 2.5.1 now
> 
> Hashes I've used locally in my overlay are:
> 
> ```nix
> version = "2.5.1";
> vendorHash = "sha256-2fThvz/5A1/EyS6VTUQQa5Unx1BzYfsVRE18xOHtLHE=";
> srcHash = "sha256-BuFylOWR30aK7d1eN+9getR5amtAtkkhHNAPfdfASHs=";
> manifestHash = "sha256-bIIK8igtx0gUcn3hlBohE0MG9PMhyThz4a71pkonBpE=";
> ```

There is an update script in the fluxcd folder, but thanks for the insights. Let's get this in first and then move on to update the patch afterwards unless there is a serious bug in the minor release?
