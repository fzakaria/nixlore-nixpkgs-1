From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanboard: init at 1.2.42
Date: Mon, 09 Dec 2024 00:09:54 +0000
Message-ID: <357229.rc1875107572@nixpkgs.nixlore.dev>
In-Reply-To: <357229.rc1875087111@nixpkgs.nixlore.dev>
References: <357229@nixpkgs.nixlore.dev> <357229.rc1875087111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357229#discussion_r1875107572
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanboard/package.nix b/pkgs/by-name/ka/kanboard/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests = lib.optionalAttrs stdenvNoCC.hostPlatform.isLinux {
> +      inherit (nixosTests) kanbaord;

😢 has been fixed
