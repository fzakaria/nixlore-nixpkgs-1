From: "5aaee9" <5aaee9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.yt6801: init at 1.0.29
Date: Thu, 07 Nov 2024 08:53:18 +0000
Message-ID: <349513.rc1832284578@nixpkgs.nixlore.dev>
In-Reply-To: <349513.rc1831586656@nixpkgs.nixlore.dev>
References: <349513@nixpkgs.nixlore.dev> <349513.rc1831586656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349513#discussion_r1832284578
X-GitHub-Login: 5aaee9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/yt6801/default.nix b/pkgs/os-specific/linux/yt6801/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  src = fetchzip {
> +    stripRoot = false;
> +    url = "https://www.motor-comm.com/Public/Uploads/uploadfile/files/20240812/yt6801-linux-driver-${version}.zip";
> +    sha256 = "sha256-oz6CeOUN6QWKXxe3WUZljhGDTFArsknjzBuQ4IchGeU=";
> +  };
> +
> +  buildInputs = [ kmod ];
> +  nativeBuildInputs = kernel.moduleBuildDependencies;

Updated
