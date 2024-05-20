From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.{cov-core,nose-cov,dyn,pylti}: drop
Date: Mon, 20 May 2024 17:56:04 +0000
Message-ID: <313182.c2120929735@nixpkgs.nixlore.dev>
In-Reply-To: <313182@nixpkgs.nixlore.dev>
References: <313182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313182#issuecomment-2120929735
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There appear to be some side effects.
> 
> There's an alias for covCore [here](https://github.com/NixOS/nixpkgs/blob/6031d4a7005069ff15d2cfd375edef7838c78946/pkgs/top-level/python-aliases.nix#L95).
> 
> cov-core is also an input to python3Package.dyn and python3Packages.pylti

Oops. Those packages have also been removed since they were old and unmaintained. Can you have a look again?
