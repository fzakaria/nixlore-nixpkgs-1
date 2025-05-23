From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quick-webapps: init at 1.0.2
Date: Fri, 23 May 2025 18:14:18 +0000
Message-ID: <408513.rc2105197500@nixpkgs.nixlore.dev>
In-Reply-To: <408513.rc2105096275@nixpkgs.nixlore.dev>
References: <408513@nixpkgs.nixlore.dev> <408513.rc2105096275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408513#discussion_r2105197500
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quick-webapps/package.nix b/pkgs/by-name/qu/quick-webapps/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  buildInputs = [
> +    libxkbcommon
> +    openssl
> +  ];
> +
> +  env = {
> +    VERGEN_GIT_COMMIT_DATE = "2025-05-01";

This is already set by the `libcosmicAppHook`: https://github.com/NixOS/nixpkgs/blob/3765ba2acfb2fc9f9382cee1ac6a2a5e4ce55f87/pkgs/by-name/li/libcosmicAppHook/libcosmic-app-hook.sh#L12
