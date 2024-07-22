From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aquamarine: init at 0.1.1; hyprwayland-scanner: 0.3.10 -> 0.4.0; hyprlock: 0.4.0 -> 0.4.1
Date: Mon, 22 Jul 2024 08:09:44 +0000
Message-ID: <328960.rc1686145979@nixpkgs.nixlore.dev>
In-Reply-To: <328960.patch.dcaa3e8792b0@nixpkgs.nixlore.dev>
References: <328960@nixpkgs.nixlore.dev> <328960.patch.dcaa3e8792b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328960#discussion_r1686145979
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aq/aquamarine/package.nix b/pkgs/by-name/aq/aquamarine/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  };
> +
> +  meta = {
> +    changelog = "https://github.com/hyprwm/aquamarine/releases/tag/${finalAttrs.version}";
> +    description = "A very light linux rendering backend library";
> +    homepage = "https://github.com/hyprwm/aquamarine";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ johnrtitor ];

Please also add me here.
