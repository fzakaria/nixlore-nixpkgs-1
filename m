From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter_rust_bridge_codegen: init a 2.6.0
Date: Fri, 29 Nov 2024 07:34:45 +0000
Message-ID: <356576.rc1863074226@nixpkgs.nixlore.dev>
In-Reply-To: <356576.patch.de031293aa0f@nixpkgs.nixlore.dev>
References: <356576@nixpkgs.nixlore.dev> <356576.patch.de031293aa0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356576#discussion_r1863074226
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flutter_rust_bridge_codegen/package.nix b/pkgs/by-name/fl/flutter_rust_bridge_codegen/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-SGbl1l2jtANO9QMNz9GDXI794RY/K+ldpmDxLkqAa+Y=";
> +    fetchSubmodules = true;
> +  };
> +
> +  cargoHash = "sha256-b+duVR3vn1HrhUcVucHfzjTDhbru3+IYVNS3ji6LGto=";
> +  cargoBuildFlags = "--package ${pname}";
> +  cargoTestFlags = "--package ${pname}";

I would avoid pname #277994
