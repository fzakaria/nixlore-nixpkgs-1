From: "juliusrickert" <juliusrickert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudprober: init at 0.14.0
Date: Sun, 18 May 2025 23:07:52 +0000
Message-ID: <406437.c2889262725@nixpkgs.nixlore.dev>
In-Reply-To: <406437@nixpkgs.nixlore.dev>
References: <406437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406437#issuecomment-2889262725
X-GitHub-Login: juliusrickert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)
> 
> Command: `nixpkgs-review pr 406437`
> 
> Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/14977118135
> 
> ### `x86_64-linux`
> ❌ 1 package failed to build:
> ### `aarch64-linux`
> ❌ 1 package failed to build:
> ### `x86_64-darwin`
> ❌ 1 package failed to build:
> ### `aarch64-darwin`
> ❌ 1 package failed to build:

The build fails because one of the tests tries to resolve hostnames via DNS (I think): [logs for aarch64-linux](https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/14977118135/job/42072144024#step:7:555).
