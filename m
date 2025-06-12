From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add multiple GPIO related packages by @joan2937
Date: Thu, 12 Jun 2025 23:35:46 +0000
Message-ID: <352308.rc2143825135@nixpkgs.nixlore.dev>
In-Reply-To: <352308.patch.22162d223e0e@nixpkgs.nixlore.dev>
References: <352308@nixpkgs.nixlore.dev> <352308.patch.22162d223e0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352308#discussion_r2143825135
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pigpio/package.nix b/pkgs/by-name/pi/pigpio/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  meta = {
> +    description = "C library for the Raspberry which allows control of the General Purpose Input Outputs (GPIO)";
> +    homepage = "https://github.com/joan2937/pigpio";
> +    license = with lib.licenses; [ unlicense ];

```suggestion
    license = lib.licenses.unlicense;
