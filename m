From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Fri, 12 Apr 2024 09:15:15 +0000
Message-ID: <296461.rc1562282025@nixpkgs.nixlore.dev>
In-Reply-To: <296461.patch.9032d723d020@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev> <296461.patch.9032d723d020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1562282025
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmamba/package.nix b/pkgs/by-name/li/libmamba/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    (lib.cmakeBool "BUILD_SHARED" true)
> +  ];
> +
> +  meta = {
> +    description = "The library for the fast Cross-Platform Package Manager";
> +    homepage = "https://github.com/mamba-org/mamba";
> +    license = lib.licenses.bsd3;
> +    maintainers = [ lib.maintainers.ericthemagician ];

If we don't set platforms here, hydra will not built it for macos IIRC
