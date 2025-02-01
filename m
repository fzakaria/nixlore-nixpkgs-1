From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moondeck-buddy: init at 1.6.3
Date: Sat, 01 Feb 2025 20:43:04 +0000
Message-ID: <375287.rc1938342440@nixpkgs.nixlore.dev>
In-Reply-To: <375287.patch.daa6992e93a4@nixpkgs.nixlore.dev>
References: <375287@nixpkgs.nixlore.dev> <375287.patch.daa6992e93a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375287#discussion_r1938342440
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moondeck-buddy/package.nix b/pkgs/by-name/mo/moondeck-buddy/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    mainProgram = "MoonDeckBuddy";
> +    description = "Helper to work with moonlight on a steamdeck";
> +    homepage = "https://github.com/FrogTheFrog/${pname}";
> +    changelog = "https://github.com/FrogTheFrog/${pname}/releases/tag/v${version}";

finalAttrs
