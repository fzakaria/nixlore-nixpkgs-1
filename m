From: "HannesGitH" <HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neohtop: init at 1.1.1
Date: Thu, 21 Nov 2024 10:23:05 +0000
Message-ID: <356826.rc1851777340@nixpkgs.nixlore.dev>
In-Reply-To: <356826.rc1847681602@nixpkgs.nixlore.dev>
References: <356826@nixpkgs.nixlore.dev> <356826.rc1847681602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356826#discussion_r1851777340
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neohtop/package.nix b/pkgs/by-name/ne/neohtop/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  ];
> +  cargoRoot = "src-tauri";
> +  cargoLock.lockFile = ./Cargo.lock;
> +  npmDeps = fetchNpmDeps {
> +    inherit src;
> +    hash = "sha256-6FWowWVVeU7U5aM4WGVWv0WmauLv/F4mtSdjNeeF6eQ=";
> +  };
> +  cargoHash = "";

also see https://github.com/NixOS/nixpkgs/pull/354565#issuecomment-2479346612
