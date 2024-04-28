From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] projecthelper: init at 0.5.1
Date: Sun, 28 Apr 2024 21:28:52 +0000
Message-ID: <292183.rc1582397575@nixpkgs.nixlore.dev>
In-Reply-To: <292183.rc1582396505@nixpkgs.nixlore.dev>
References: <292183@nixpkgs.nixlore.dev> <292183.rc1582396505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292183#discussion_r1582397575
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projecthelper/package.nix b/pkgs/by-name/pr/projecthelper/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    x86_64-darwin = "https://github.com/NoUseFreak/projecthelper/releases/download/v0.5.1/projecthelper_Darwin_x86_64.tar.gz";
> +    aarch64-darwin = "https://github.com/NoUseFreak/projecthelper/releases/download/v0.5.1/projecthelper_Darwin_arm64.tar.gz";
> +  };
> +in
> +stdenvNoCC.mkDerivation {
> +  pname = "projecthelper";
> +  version = "0.5.1";
> +  src = fetchurl {

name is misleading, nearly all archives are supported, All hashes must be updated
