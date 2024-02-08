From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inotify-info: init at unstable-2024-01-05
Date: Thu, 08 Feb 2024 06:20:22 +0000
Message-ID: <286538.rc1482459140@nixpkgs.nixlore.dev>
In-Reply-To: <286538.patch.248d90e6ec20@nixpkgs.nixlore.dev>
References: <286538@nixpkgs.nixlore.dev> <286538.patch.248d90e6ec20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286538#discussion_r1482459140
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inotify-info/package.nix b/pkgs/by-name/in/inotify-info/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 _release/inotify-info $out/bin/inotify-info
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

Sort attributes alphabetically and add meta.mainProgram
