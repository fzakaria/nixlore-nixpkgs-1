From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mesa: reword expression
Date: Mon, 26 Feb 2024 06:07:40 +0000
Message-ID: <286071.rc1502080787@nixpkgs.nixlore.dev>
In-Reply-To: <286071.patch.ffe2d2fe9db0@nixpkgs.nixlore.dev>
References: <286071@nixpkgs.nixlore.dev> <286071.patch.ffe2d2fe9db0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286071#discussion_r1502080787
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -60,29 +91,29 @@
> [...]
> +    This or the mesa attribute (which also contains GLU) are small (~ 2 MB, mostly headers)
> +    and are designed to be the buildInput of other packages.
> +  - DRI drivers are compiled into $drivers output, which is much bigger and
> +    depends on LLVM. These should be searched at runtime in
> +    "/run/opengl-driver{,-32}/lib/*" and so are kind-of impure (given by NixOS).
> +    (I suppose on non-NixOS one would create the appropriate symlinks from there.)
> +  - libOSMesa is in $osmesa (~4 MB)
> +*/

And this
