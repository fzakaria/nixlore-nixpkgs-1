From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Phoenix & Dove: init at 2025.02.21.1
Date: Sun, 09 Feb 2025 15:38:37 +0000
Message-ID: <380398.rc1948135030@nixpkgs.nixlore.dev>
In-Reply-To: <380398.patch.4cc6935210a5@nixpkgs.nixlore.dev>
References: <380398@nixpkgs.nixlore.dev> <380398.patch.4cc6935210a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380398#discussion_r1948135030
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dove/package.nix b/pkgs/by-name/do/dove/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A suite of configurations & advanced modifications for Mozilla Thunderbird with a focus on privacy, security, freedom, & usability";
> +    homepage = "https://dove.celenity.dev/";
> +    license = lib.licenses.gpl3Plus;

Why is this gpl3Plus instead of gpl3Only?
