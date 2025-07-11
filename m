From: "terrorbyte" <terrorbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcp: init at 0.9.2
Date: Fri, 11 Jul 2025 16:51:13 +0000
Message-ID: <361923.c3063020809@nixpkgs.nixlore.dev>
In-Reply-To: <361923@nixpkgs.nixlore.dev>
References: <361923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361923#issuecomment-3063020809
X-GitHub-Login: terrorbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)
> 
> Command: `nixpkgs-review pr 361923`
> 
> Logs: https://github.com/timon-schelling/run-nixpkgs-review/actions/runs/15914872379
> ### `x86_64-linux` (sandbox = true)
> ✅ 1 package built:
> 
> 
> ### `aarch64-linux` (sandbox = true)
> ✅ 1 package built:
> 
> 
> ### `x86_64-darwin` (sandbox = true)
> ❌ 1 package failed to build:
> 
> 
> Error logs: `x86_64-darwin`
> 
> ### `aarch64-darwin` (sandbox = true)
> ❌ 1 package failed to build:
> 
> 
> Error logs: `aarch64-darwin`

I unfortunately do not have a Darwin/mac to test this with, but I applied some buildtime checks for skipping the tests and bumped versions again.
