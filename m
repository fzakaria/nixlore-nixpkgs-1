From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.23
Date: Tue, 29 Apr 2025 12:48:12 +0000
Message-ID: <397658.rc2066260071@nixpkgs.nixlore.dev>
In-Reply-To: <397658.patch.795f25b77353@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev> <397658.patch.795f25b77353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658#discussion_r2066260071
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fmpy/default.nix b/pkgs/development/python-modules/fmpy/default.nix
> @@ -0,0 +1,215 @@
> [...]
> +
> +  meta = {
> +    broken = enableRemoting;
> +    description = "Simulate Functional Mockup Units (FMUs) in Python";
> +    homepage = "https://github.com/CATIA-Systems/FMPy";
> +    license = with lib.licenses; [ bsd2 ];
> +    maintainers = with lib.maintainers; [ tmplt ];
> +    platforms = with lib.platforms; linux ++ darwin ++ windows;

This is pretty much the same as `lib.platforms.all;`.
