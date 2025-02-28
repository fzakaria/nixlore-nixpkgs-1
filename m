From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airtame: init at 4.12.0
Date: Fri, 28 Feb 2025 06:31:38 +0000
Message-ID: <385723.rc1974877251@nixpkgs.nixlore.dev>
In-Reply-To: <385723.patch.e0eaefa7f609@nixpkgs.nixlore.dev>
References: <385723@nixpkgs.nixlore.dev> <385723.patch.e0eaefa7f609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385723#discussion_r1974877251
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/airtame/package.nix b/pkgs/by-name/ai/airtame/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Airtame official screen streaming application";
> +    homepage = "https://airtame.com";
> +    downloadPage = "https://downloads.airtame.com/app/latest/linux/Airtame-${finalAttrs.version}.deb";
> +    mainProgram = pname;

Please don't reuse pname.
