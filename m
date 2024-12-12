From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bolt-launcher: fix fhsenv version
Date: Thu, 12 Dec 2024 21:31:02 +0000
Message-ID: <364686.c2540051927@nixpkgs.nixlore.dev>
In-Reply-To: <364686@nixpkgs.nixlore.dev>
References: <364686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364686#issuecomment-2540051927
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM! For future reference, is `pname` the standard name that is to be used when packaging derivations in general, or is that mostly for `buildFHSEnv`?

see: #103997

currently internally it is still used as `name = "${pname}-${version}"` but parsing version information (needed for updates) from the packages is hard without this split.
