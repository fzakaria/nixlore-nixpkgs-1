From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add multiple GPIO related packages by @joan2937
Date: Thu, 12 Jun 2025 23:41:28 +0000
Message-ID: <352308.rc2143829456@nixpkgs.nixlore.dev>
In-Reply-To: <352308.patch.22162d223e0e@nixpkgs.nixlore.dev>
References: <352308@nixpkgs.nixlore.dev> <352308.patch.22162d223e0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352308#discussion_r2143829456
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pigpio/package.nix b/pkgs/by-name/pi/pigpio/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    hash = "sha256-Z+SwUlBbtWtnbjTe0IghR3gIKS43ZziN0amYtmXy7HE=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  meta = {

changelog missing
