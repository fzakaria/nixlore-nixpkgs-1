From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skeditor: init at 2.8.1
Date: Mon, 28 Oct 2024 12:19:02 +0000
Message-ID: <351582.rc1818961518@nixpkgs.nixlore.dev>
In-Reply-To: <351582.rc1818022377@nixpkgs.nixlore.dev>
References: <351582@nixpkgs.nixlore.dev> <351582.rc1818022377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351582#discussion_r1818961518
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skeditor/package.nix b/pkgs/by-name/sk/skeditor/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  dotnet-sdk = dotnetCorePackages.sdk_8_0;
> +  dotnet-runtime = dotnetCorePackages.runtime_8_0;
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = with lib; {
> +    description = "SkEditor is an app for editing Skript files";

This is not resolved. It is a convention documented here: https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
