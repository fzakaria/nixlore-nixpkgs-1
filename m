From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: move to buildPythonPackage
Date: Wed, 23 Oct 2024 21:12:40 +0000
Message-ID: <350654.c2433473771@nixpkgs.nixlore.dev>
In-Reply-To: <350654@nixpkgs.nixlore.dev>
References: <350654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350654#issuecomment-2433473771
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overall looks good to me. Good job !

Have you had a look at the `versionCheckHook` case ?

> From my experience, having `versionCheckHook` in `nativeInstallCheckInputs` is not working when using `buildPythonPackage`. You have to move it to `nativeCheckInputs`.
> 
> Feel free to try messing up the `--version` flag first for instance (to ensure whether it works or not).
