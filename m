From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Wed, 29 Nov 2023 08:11:33 +0000
Message-ID: <270727.rc1408900521@nixpkgs.nixlore.dev>
In-Reply-To: <270727.patch.dbd8cb9d460a@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev> <270727.patch.dbd8cb9d460a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#discussion_r1408900521
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/etc-overlay.section.md b/nixos/doc/manual/development/etc-overlay.section.md
> @@ -0,0 +1,28 @@
> [...]
> +setting:
> +
> +```nix
> +system.etc.overlay.mutable = false;
> +```
> +
> +The overlay is atomically replaced during system switch. However, files that
> +have been modified will NOT be overwritten. This is the biggest change compare

```suggestion
have been modified will NOT be overwritten. This is the biggest change compared
```
