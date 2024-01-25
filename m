From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsc: init at 1.3
Date: Thu, 25 Jan 2024 14:04:08 +0000
Message-ID: <283431.rc1466425164@nixpkgs.nixlore.dev>
In-Reply-To: <283431.rc1466398966@nixpkgs.nixlore.dev>
References: <283431@nixpkgs.nixlore.dev> <283431.rc1466398966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283431#discussion_r1466425164
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gs/gsc/package.nix b/pkgs/by-name/gs/gsc/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sha256 = "sha256-U5lP8tpk8Vfsg2GMC80Az/oHdmqHApYZFX01clT/moo=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  preConfigure = "substituteInPlace gsc.c --replace '/usr/share/GSC' '${placeholder "out"}/share/GSC'";

Sure, I forfgot to run nixfmt...
