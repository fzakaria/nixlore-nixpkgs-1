From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] azure-sdk-for-cpp: init at various versions
Date: Mon, 28 Oct 2024 12:11:32 +0000
Message-ID: <348202.rc1818951433@nixpkgs.nixlore.dev>
In-Reply-To: <348202.rc1818940959@nixpkgs.nixlore.dev>
References: <348202@nixpkgs.nixlore.dev> <348202.rc1818940959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348202#discussion_r1818951433
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/security-attestation.nix b/pkgs/development/libraries/azure-sdk-for-cpp/security-attestation.nix
> @@ -0,0 +1,53 @@
> [...]
> +    "-DWARNINGS_AS_ERRORS=OFF"
> +  ];
> +
> +  postInstall = ''
> +    moveToOutput "share" $dev
> +  '';
> +
> +  doCheck = false;

Looks like testing is [quite an endeavor](https://github.com/Azure/azure-sdk-for-cpp/blob/main/CONTRIBUTING.md#testing-the-project).
