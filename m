From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] test-driver: Implement debugging breakpoint hooks
Date: Sun, 06 Jul 2025 14:18:36 +0000
Message-ID: <422066.rc2188343047@nixpkgs.nixlore.dev>
In-Reply-To: <422066.patch.d6b326d6590f@nixpkgs.nixlore.dev>
References: <422066@nixpkgs.nixlore.dev> <422066.patch.d6b326d6590f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422066#discussion_r2188343047
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -284,3 +284,54 @@ id-prefix: test-opt-
> [...]
> +This can be either done when something in the test fails, e.g.
> +
> +```nix
> +{
> +  nodes.machine = {};
> +
> +  sshBackdoor.enable = true;
> +  enableDenbugHook = true;

```suggestion
  enableDebugHook = true;
```
