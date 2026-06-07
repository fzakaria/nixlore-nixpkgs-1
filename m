From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thrive: init at 1.6.0
Date: Sun, 07 Jun 2026 12:25:57 +0000
Message-ID: <521762.rc3369339783@nixpkgs.nixlore.dev>
In-Reply-To: <521762.patch.6fdb1ad63ad5@nixpkgs.nixlore.dev>
References: <521762@nixpkgs.nixlore.dev> <521762.patch.6fdb1ad63ad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521762#discussion_r3369339783
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260607122557.Pb2cH3m7MrKB_33iBmcz48eqLeJcjAqEZTX80PSsQ9o@z>

> diff --git a/pkgs/by-name/th/thrive/package.nix b/pkgs/by-name/th/thrive/package.nix
> @@ -0,0 +1,271 @@
> [...]
> +          elements, and scientific inspiration from biology. The source project uses the Godot engine with C#.
> +        '';
> +        homepage = "https://revolutionarygamesstudio.com/";
> +        changelog = "https://github.com/Revolutionary-Games/Thrive/releases/tag/v${finalAttrs.version}";
> +        license = lib.licenses.gpl3Plus;
> +        maintainers = with lib.maintainers; [ philocalyst ];
> +        mainProgram = "thrive";
> +        platforms = lib.platforms.all;

Seems too optimistic, especially since linux only supports x86_64 and aarch64. Maybe just list the supported platforms manually?
