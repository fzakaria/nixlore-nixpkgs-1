From: "obreitwi" <obreitwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azure-cli-extensions.rdbms-connect: init at 1.0.6
Date: Sun, 16 Jun 2024 17:03:48 +0000
Message-ID: <317841.rc1641921148@nixpkgs.nixlore.dev>
In-Reply-To: <317841.rc1641862097@nixpkgs.nixlore.dev>
References: <317841@nixpkgs.nixlore.dev> <317841.rc1641862097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317841#discussion_r1641921148
X-GitHub-Login: obreitwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/azure-cli/extensions-manual.nix b/pkgs/tools/admin/azure-cli/extensions-manual.nix
> @@ -1,5 +1,7 @@
> -{ mkAzExtension
> -, python3Packages
> +{
> +  mkAzExtension,
> +  mycli,
> +  python3Packages,
>  }:

Reformatted via `nixfmt-classic`. Btw is that the "official" formatter for `azure-cli` at the moment?

Because right now I get diffs for `nixfmt-rfc-style` (obviously) and `alejandra`, but also nixfmt-classic`.
