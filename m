From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] exegol: 4.3.9 -> 4.3.10
Date: Wed, 12 Mar 2025 13:49:16 +0000
Message-ID: <389092.c2717949756@nixpkgs.nixlore.dev>
In-Reply-To: <389092@nixpkgs.nixlore.dev>
References: <389092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389092#issuecomment-2717949756
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Build error:
> > ```shell
> > > Running phase: pythonRuntimeDepsCheckHook
> > > Executing pythonRuntimeDepsCheck
> > > Checking runtime dependencies for exegol-4.3.10-py3-none-any.whl
> > >   - tzlocal not installed
> > ```

Can you please add this missing dependency, then we will see how the CI is behaving, then we will continue from there. Thank you.
