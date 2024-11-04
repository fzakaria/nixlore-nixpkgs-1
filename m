From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nixpkgs documentation: reword info about version testers
Date: Mon, 04 Nov 2024 09:20:58 +0000
Message-ID: <348025.rc1827420116@nixpkgs.nixlore.dev>
In-Reply-To: <348025.patch.c2d89a15ae88@nixpkgs.nixlore.dev>
References: <348025@nixpkgs.nixlore.dev> <348025.patch.c2d89a15ae88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348025#discussion_r1827420116
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/versionCheckHook.section.md b/doc/hooks/versionCheckHook.section.md
> @@ -16,20 +22,67 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +Given the current limitations of Nixpkgs's tooling and CI, `versionCheckHook` fits better in most of typical situations.
> +
> +Below we tabulate the differences between `versionCheckHook` and `testers.testVersion`.
> +
> +
> +| Item                                   | `versionCheckHook`                                                                                                                                            | `testers.testVersion`                                                                                                                                                                                       |
> +|:---------------------------------------|:-------------------------------------------------------------------------------------------------------------------------------------------------------------:|:-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------:|

Nit: Looks better IMO when lines are aligned to the left.
