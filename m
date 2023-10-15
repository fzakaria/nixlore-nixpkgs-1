From: "nek0" <nek0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krita: 5.1.5 -> 5.2.0
Date: Sun, 15 Oct 2023 09:50:46 +0000
Message-ID: <261138.rc1359844746@nixpkgs.nixlore.dev>
In-Reply-To: <261138.rc1359754613@nixpkgs.nixlore.dev>
References: <261138@nixpkgs.nixlore.dev> <261138.rc1359754613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261138#discussion_r1359844746
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zu/zug/package.nix b/pkgs/by-name/zu/zug/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  buildInputs = [
> +    cmake
> +    boost
> +  ];
> +  cmakeFlags = [
> +    "-Dzug_BUILD_TESTS=OFF"
> +    "-Dzug_BUILD_EXAMPLES=OFF"
> +  ];

test enabled again and build confirmed.
