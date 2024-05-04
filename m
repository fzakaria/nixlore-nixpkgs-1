From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage, buildPythonApplication: make doCheck default less confusing
Date: Sat, 04 May 2024 17:22:52 +0000
Message-ID: <308377.c2094312414@nixpkgs.nixlore.dev>
In-Reply-To: <308377@nixpkgs.nixlore.dev>
References: <308377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308377#issuecomment-2094312414
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ShamrockLee, thanks for this. Apologies if my confusion about around the `doCheck` default for regular and python packages still persist. Maybe you could help clear it up. What is the motivation for `doCheck` to be `true` for python packages / applications opposed to it being `false` for the (majority?) of regular packages?

Also: should this information about what (`doCheck` and/or `doInstallCheck`) to use for python packages / applications find its way to the [Python-specific section of the Nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#python)?
