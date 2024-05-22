From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woof-doom: init at 14.5.0
Date: Wed, 22 May 2024 16:50:38 +0000
Message-ID: <313246.rc1610330709@nixpkgs.nixlore.dev>
In-Reply-To: <313246.rc1610319837@nixpkgs.nixlore.dev>
References: <313246@nixpkgs.nixlore.dev> <313246.rc1610319837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313246#discussion_r1610330709
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/woof-doom/package.nix b/pkgs/by-name/wo/woof-doom/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  meta = {
> +    description = "Woof! is a continuation of the Boom/MBF bloodline of Doom source ports";
> +    homepage = "https://github.com/fabiangreffrath/woof";
> +    changelog = "https://github.com/fabiangreffrath/woof/blob/${finalAttrs.src.rev}/CHANGELOG.md";
> +    license = lib.licenses.gpl2Only;
> +    maintainers = with lib.maintainers; [ keenanweaver ];
> +    mainProgram = "woof";
> +    platforms = lib.platforms.linux;

Good thinking. Just added. I won't be able to test on Mac/Windows, so hopefully it works!
