From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] motoc: init at 0.2.0
Date: Sat, 07 Sep 2024 16:53:40 +0000
Message-ID: <340172.rc1748677030@nixpkgs.nixlore.dev>
In-Reply-To: <340172.rc1747999475@nixpkgs.nixlore.dev>
References: <340172@nixpkgs.nixlore.dev> <340172.rc1747999475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340172#discussion_r1748677030
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/motoc/package.nix b/pkgs/by-name/mo/motoc/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  meta = {
> +    description = "MOnado Tracking Origin Calibration program";
> +    homepage = "https://github.com/galister/motoc";
> +    changelog = "https://github.com/galister/motoc/releases";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ pandapip1 ];
> +    mainProgram = "motoc";
> +    platforms = lib.platforms.all;

Good to know, thanks. I'll address that in a future PR, I'd like to get this merged first.
