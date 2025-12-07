From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] azure-sdk-for-cpp: init at various versions
Date: Sun, 07 Dec 2025 15:33:11 +0000
Message-ID: <348202.rc2596388104@nixpkgs.nixlore.dev>
In-Reply-To: <348202.patch.651d15c226bd@nixpkgs.nixlore.dev>
References: <348202@nixpkgs.nixlore.dev> <348202.patch.651d15c226bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348202#discussion_r2596388104
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/core-tracing-opentelemetry.nix b/pkgs/development/libraries/azure-sdk-for-cpp/core-tracing-opentelemetry.nix
> @@ -0,0 +1,70 @@
> [...]
> +    "-DWARNINGS_AS_ERRORS=OFF"
> +  ];
> +
> +  postInstall = ''
> +    moveToOutput "share" $dev
> +  '';
> +
> +  doCheck = false;

Is it because some checks are failing or this package doesn't provide build-time checks?
Could you add a comment to briefly explain the reason?
