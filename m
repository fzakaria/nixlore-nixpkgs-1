From: "inexcode" <inexcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-brother-dcpt310: init at 1.0.1
Date: Sun, 24 Nov 2024 13:15:26 +0000
Message-ID: <309096.rc1855448181@nixpkgs.nixlore.dev>
In-Reply-To: <309096.rc1855166312@nixpkgs.nixlore.dev>
References: <309096@nixpkgs.nixlore.dev> <309096.rc1855166312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309096#discussion_r1855448181
X-GitHub-Login: inexcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-brother-dcpt310/package.nix b/pkgs/by-name/cu/cups-brother-dcpt310/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +  gnugrep,
> +  coreutils,
> +  ghostscript,
> +  file,
> +  pkgsi686Linux,
> +}:
> +
> +stdenvNoCC.mkDerivation rec {

I'm using `finalAttrs` for the first time, could you please tell me if I applied it correctly in the new commit?
