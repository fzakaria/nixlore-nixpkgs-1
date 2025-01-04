From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nezha-theme-user: init at 1.12.1
Date: Sat, 04 Jan 2025 08:56:47 +0000
Message-ID: <364145.rc1902877069@nixpkgs.nixlore.dev>
In-Reply-To: <364145.rc1902868773@nixpkgs.nixlore.dev>
References: <364145@nixpkgs.nixlore.dev> <364145.rc1902868773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364145#discussion_r1902877069
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nezha-theme-user/package.nix b/pkgs/by-name/ne/nezha-theme-user/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    runHook preInstall
> +
> +    cp -r dist $out
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {

Ok, I see, thanks for the clarification.
