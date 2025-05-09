From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nelm: init at 1.3.0
Date: Fri, 09 May 2025 16:18:34 +0000
Message-ID: <405390.rc2082020805@nixpkgs.nixlore.dev>
In-Reply-To: <405390.patch.7db1e8551eb0@nixpkgs.nixlore.dev>
References: <405390@nixpkgs.nixlore.dev> <405390.patch.7db1e8551eb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405390#discussion_r2082020805
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nelm/package.nix b/pkgs/by-name/ne/nelm/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  vendorHash = "sha256-kLFQtRAsxA7fdQIgpa0eV3hSpX5pAGT1DTGeGkawvVk=";
> +
> +  subPackages = [ "cmd/nelm" ];
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +    versionCheckHook

this should be in `nativeInstallCheckInputs`
