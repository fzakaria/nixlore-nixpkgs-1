From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Allow redeploying to interactive tests
Date: Thu, 08 Aug 2024 13:57:47 +0000
Message-ID: <281331.rc1709571569@nixpkgs.nixlore.dev>
In-Reply-To: <281331.patch.770bf1ce88ac@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev> <281331.patch.770bf1ce88ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331#discussion_r1709571569
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
> @@ -90,6 +107,35 @@ $ ./result/bin/nixos-test-driver --keep-vm-state
> [...]
> +executable produced by the command provided.
> +
> +```py
> +>>> rebuild("nix-build . -A nixosTests.login.driverInteractive")
> +```
> +
> +By default the new `nixos-test-driver` executable is assumed to be located at
> +the same place the running driver was launched from. This works because the

```suggestion
the same place the running driver was launched from. This works when the
```
