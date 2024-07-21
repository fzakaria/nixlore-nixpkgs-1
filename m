From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Sun, 21 Jul 2024 21:26:44 +0000
Message-ID: <324693.rc1685814863@nixpkgs.nixlore.dev>
In-Reply-To: <324693.patch.1fc79d2643d0@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev> <324693.patch.1fc79d2643d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#discussion_r1685814863
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/patches.nix b/pkgs/applications/virtualization/xen/patches.nix
> @@ -0,0 +1,63 @@
> [...]
> +    tag = "4.17.4-3";
> +    hash = "sha256-BUtYt0mM3bURVaGv4oDznzxx1Wo4sfOpGV5GB8qc5Ns=";
> +  };
> +  QUBES_docs-xen-headers-use-alphabetical-sorting-for-incont = qubesPatch {
> +    name = "1102-docs-xen-headers-use-alphabetical-sorting-for-incont";
> +    tag = "4.17.4-3";
> +    hash = "sha256-mQUp2w9lUb7KDq5MuPQjs6y7iuMDeXoZjDjlXfa5z44=";
> +  };

This is the current version. Qubes has not updated to Xen 4.18/4.19 yet.

Unrelated, but I've also merged these patches into one. It's easier to just call `QUBES_REPRODUCIBLE_BUILDS` in the build file.
