From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bacon: 3.9.0 -> 3.9.1
Date: Tue, 28 Jan 2025 13:33:43 +0000
Message-ID: <377529.rc1932174626@nixpkgs.nixlore.dev>
In-Reply-To: <377529.rc1932139983@nixpkgs.nixlore.dev>
References: <377529@nixpkgs.nixlore.dev> <377529.rc1932139983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377529#discussion_r1932174626
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bacon/package.nix b/pkgs/by-name/ba/bacon/package.nix
> @@ -6,40 +6,52 @@
> [...]
> +    hash = "sha256-TniEPcY3mK5LO9CBXi5kgnUQkOeDwF9n1K0kSn4ucKk=";
>    };
>  
> -  cargoHash = "sha256-KS1SXrRqjvRom2zZOaaZZOMK2CRUwVmtXC2ilDfaEG0=";
> +  cargoHash = "sha256-5pY43PH2I4L/QsNnJffBGiRtuZrnLVCxjo0YseLsEMc=";
>  
> -  nativeBuildInputs = [
> +  buildFeatures = lib.optional withSound "sound";

Makes sense !
