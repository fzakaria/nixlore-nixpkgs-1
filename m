From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waydroid-helper: init at 0.1.2
Date: Fri, 07 Feb 2025 23:08:55 +0000
Message-ID: <378653.rc1947303228@nixpkgs.nixlore.dev>
In-Reply-To: <378653.patch.267395e20bc7@nixpkgs.nixlore.dev>
References: <378653@nixpkgs.nixlore.dev> <378653.patch.267395e20bc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378653#discussion_r1947303228
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waydroid-helper/package.nix b/pkgs/by-name/wa/waydroid-helper/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    mesonCheckPhase
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Provides a user-friendly way to configure Waydroid and install extensions";
> +    homepage = "https://github.com/ayasa520/waydroid-helper";

add changelog
