From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Fri, 10 May 2024 08:29:15 +0000
Message-ID: <290715.c2104179547@nixpkgs.nixlore.dev>
In-Reply-To: <290715@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#issuecomment-2104179547
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which version of pnpm were you using?
> It looks like this was a bug
> [pnpm/pnpm#7184](https://github.com/pnpm/pnpm/issues/7184)

Thanks for trying to help, I used simply `fetchPnpmDeps1` (which we don't like the name of it, but) it supposed to use pnpm `8.15.5`.
