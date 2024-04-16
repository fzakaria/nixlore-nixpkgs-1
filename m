From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iscc: init at 6.2.2
Date: Tue, 16 Apr 2024 22:24:55 +0000
Message-ID: <300740.rc1568000672@nixpkgs.nixlore.dev>
In-Reply-To: <300740.rc1567975245@nixpkgs.nixlore.dev>
References: <300740@nixpkgs.nixlore.dev> <300740.rc1567975245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300740#discussion_r1568000672
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/iscc/package.nix b/pkgs/by-name/is/iscc/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    hash = "sha256-gRfRDQCirTOhOQl46jhyhhwzDgh5FEEKY3eyLExbhWM=";
> +  };
> +  nativeBuildInputs = [
> +    innoextract
> +    wineWow64Packages.stable
> +  ];
> +  unpackPhase = ''
> +    runHook preUnpackPhase

Good catch. Fail on my part.
