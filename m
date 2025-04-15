From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ugreen-leds-cli: init at 0.3
Date: Tue, 15 Apr 2025 14:40:10 +0000
Message-ID: <397944.rc2044790068@nixpkgs.nixlore.dev>
In-Reply-To: <397944.patch.94415470108a@nixpkgs.nixlore.dev>
References: <397944@nixpkgs.nixlore.dev> <397944.patch.94415470108a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397944#discussion_r2044790068
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ug/ugreen-leds-cli/package.nix b/pkgs/by-name/ug/ugreen-leds-cli/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    homepage = "https://github.com/miskcoo/ugreen_leds_controller";
> +    license = lib.licenses.mit;
> +    mainProgram = "ugreen_leds_cli";
> +    maintainers = with lib.maintainers; [ michaelvanstraten ];
> +    platforms = lib.platforms.linux;
> +  };
> +
> +  passthru.updateScript = nix-update-script { };

Move this between sourceRoot and postPatch.
