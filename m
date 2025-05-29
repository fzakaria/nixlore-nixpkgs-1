From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check50: init at 3.3.11
Date: Thu, 29 May 2025 20:16:08 +0000
Message-ID: <410911.rc2114682118@nixpkgs.nixlore.dev>
In-Reply-To: <410911.patch.f72358440979@nixpkgs.nixlore.dev>
References: <410911@nixpkgs.nixlore.dev> <410911.patch.f72358440979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410911#discussion_r2114682118
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lib50/default.nix b/pkgs/development/python-modules/lib50/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  dependencies = [
> +    attrs
> +    pexpect
> +    pyyaml
> +    requests
> +    termcolor
> +    jellyfish
> +    cryptography

Nit: this could be sorted.
