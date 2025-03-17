From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factorio_achievement_enabler_linux: init at 1.3
Date: Mon, 17 Mar 2025 08:27:44 +0000
Message-ID: <357431.rc1998184098@nixpkgs.nixlore.dev>
In-Reply-To: <357431.patch.91375b6298c2@nixpkgs.nixlore.dev>
References: <357431@nixpkgs.nixlore.dev> <357431.patch.91375b6298c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357431#discussion_r1998184098
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/factorio_achievement_enabler_linux/package.nix b/pkgs/by-name/fa/factorio_achievement_enabler_linux/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Factorio Achievement Enabler for Linux";
> +    homepage = "https://github.com/UnlegitSenpaii/FAE_Linux";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ henriquelay ];
> +    platforms = [ "x86_64-linux" ];

```suggestion
    platforms = [ "x86_64-linux" ];
    mainProgram = "fae_linux";
```
