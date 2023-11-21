From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.7.3 -> 3.8.0
Date: Tue, 21 Nov 2023 08:54:05 +0000
Message-ID: <267990.c1820486568@nixpkgs.nixlore.dev>
In-Reply-To: <267990@nixpkgs.nixlore.dev>
References: <267990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267990#issuecomment-1820486568
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `pytest-benchmark` needs to be added to `nativeInstallCheckInputs`
> 
> Can we instead patch out that dependency? We don't want to run benchmarks on Hydra.

Yes, this would be better.
