From: "istudyatuni" <istudyatuni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitimasu: init at 0-unstable-2023-10-24
Date: Fri, 22 Nov 2024 06:33:31 +0000
Message-ID: <357618.rc1853352907@nixpkgs.nixlore.dev>
In-Reply-To: <357618.rc1852965689@nixpkgs.nixlore.dev>
References: <357618@nixpkgs.nixlore.dev> <357618.rc1852965689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357618#discussion_r1853352907
X-GitHub-Login: istudyatuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mitimasu/package.nix b/pkgs/by-name/mi/mitimasu/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Mitimasu webfont";
> +    homepage = "https://github.com/kemomimi-no-sato/mitimasu-webfont";
> +    license = licenses.mit;
> +    platforms = platforms.linux;

I write Linux because I copy it to the Unix specific directories, but I checked and nix supports only Unix. Thanks
