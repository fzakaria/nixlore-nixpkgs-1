From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] azure-sdk-for-cpp: init at various versions
Date: Sun, 07 Dec 2025 18:16:29 +0000
Message-ID: <348202.rc2596496389@nixpkgs.nixlore.dev>
In-Reply-To: <348202.rc2596388104@nixpkgs.nixlore.dev>
References: <348202@nixpkgs.nixlore.dev> <348202.rc2596388104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348202#discussion_r2596496389
X-GitHub-Login: tobim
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

This was already discussed a bit before. https://github.com/NixOS/nixpkgs/pull/348202#discussion_r1818940959.
It looks like a lot of work and I don't think we're gaining much from it.
