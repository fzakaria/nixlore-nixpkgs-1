From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] expo-orbit: init at 2.0.4
Date: Thu, 05 Jun 2025 06:28:26 +0000
Message-ID: <413657.rc2128052014@nixpkgs.nixlore.dev>
In-Reply-To: <413657.patch.f85ca20785a6@nixpkgs.nixlore.dev>
References: <413657@nixpkgs.nixlore.dev> <413657.patch.f85ca20785a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413657#discussion_r2128052014
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/expo-orbit/package.nix b/pkgs/by-name/ex/expo-orbit/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +    meta = {
> +      homepage = "https://expo.dev/orbit";
> +      description = "Accelerate your development workflow with one-click build launches and simulator management from your menu bar ";
> +      changelog = "https://github.com/expo/orbit/releases/tag/expo-orbit-v${version}";
> +      sourceProvenance = with lib.sourceTypes; [binaryNativeCode];
> +      license = lib.licenses.mit;
> +      platforms = ["x86_64-linux"];
> +      maintainers = [];

New packages must have a maintainer. Please add yourself to `maintainers/maintainer-list.nix` and then put your username in the list here :)
