From: "teczito" <teczito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] c2000-cgt: init at 22.6.1.LTS
Date: Thu, 28 Nov 2024 07:25:40 +0000
Message-ID: <359673.rc1861633098@nixpkgs.nixlore.dev>
In-Reply-To: <359673.rc1861275339@nixpkgs.nixlore.dev>
References: <359673@nixpkgs.nixlore.dev> <359673.rc1861275339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359673#discussion_r1861633098
X-GitHub-Login: teczito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c2/c2000-cgt/package.nix b/pkgs/by-name/c2/c2000-cgt/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  package = stdenvNoCC.mkDerivation rec {
> +    pname = "cgt_c2000";
> +    version = "22.6.1.LTS";
> +
> +    filename = "ti_${pname}_${version}_linux-x64_installer.bin";
> +
> +    src = builtins.fetchurl {
> +      url = "https://dr-download.ti.com/software-development/ide-configuration-compiler-or-debugger/MD-xqxJ05PLfM/${version}/${filename}";

Yes, it's a constant across all versions.
