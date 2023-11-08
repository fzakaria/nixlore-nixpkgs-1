From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut: init at 2.0.0
Date: Wed, 08 Nov 2023 12:48:07 +0000
Message-ID: <265978.rc1386567494@nixpkgs.nixlore.dev>
In-Reply-To: <265978.rc1385542670@nixpkgs.nixlore.dev>
References: <265978@nixpkgs.nixlore.dev> <265978.rc1385542670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265978#discussion_r1386567494
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/ut/package.nix b/pkgs/by-name/ut/ut/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cmake
> +    ninja
> +  ];
> +
> +  meta = with lib; {
> +    description = "UT: C++20 μ(micro)/Unit Testing Framework";

Done
