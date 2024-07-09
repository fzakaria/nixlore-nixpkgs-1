From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pollymc-unwrapped: init at 8.0
Date: Tue, 09 Jul 2024 12:29:43 +0000
Message-ID: <325495.rc1670444482@nixpkgs.nixlore.dev>
In-Reply-To: <325495.rc1670440890@nixpkgs.nixlore.dev>
References: <325495@nixpkgs.nixlore.dev> <325495.rc1670440890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325495#discussion_r1670444482
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pollymc-unwrapped/package.nix b/pkgs/by-name/po/pollymc-unwrapped/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +    homepage = "https://github.com/fn2006/PollyMC";
> +    changelog = "https://github.com/fn2006/PollyMC/releases/tag/${finalAttrs.src.rev}";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [
> +        s0me1newithhand7s
> +    ];
> +    mainProgram = "pollymc";
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

if this will fork you can send it into `prismlauncher-unwrapped` too. :D
