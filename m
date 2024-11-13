From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: run shellcheck and shfmt on shell scripts
Date: Wed, 13 Nov 2024 09:50:50 +0000
Message-ID: <353490.rc1839868181@nixpkgs.nixlore.dev>
In-Reply-To: <353490.patch.926ba8ec9028@nixpkgs.nixlore.dev>
References: <353490@nixpkgs.nixlore.dev> <353490.patch.926ba8ec9028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353490#discussion_r1839868181
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/shell.nix b/shell.nix
> @@ -26,5 +26,8 @@ pkgs.mkShellNoCC {
>      # Helper to review Nixpkgs PRs
>      # See CONTRIBUTING.md
>      nixpkgs-review
> +    # Linter and Formatter for shell scripts
> +    shellcheck

`shellcheck-minimal` is the ShellCheck derivation `writeShellApplication` uses, which is supposedly easier to bootstrap.

```suggestion
    shellcheck-minimal
```
