From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nixpkgs documentation: reword info about version testers
Date: Tue, 05 Nov 2024 00:29:00 +0000
Message-ID: <348025.rc1828569661@nixpkgs.nixlore.dev>
In-Reply-To: <348025.rc1827420116@nixpkgs.nixlore.dev>
References: <348025@nixpkgs.nixlore.dev> <348025.rc1827420116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348025#discussion_r1828569661
X-GitHub-Login: AndersonTorres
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

I will remove these lines, at least until I discover why the manual was not built.
