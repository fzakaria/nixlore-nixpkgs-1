From: "Emiliaaah" <Emiliaaah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] finalmouse-udev-rules: init package
Date: Sun, 04 May 2025 15:25:48 +0000
Message-ID: <404038.rc2072644767@nixpkgs.nixlore.dev>
In-Reply-To: <404038.rc2072597893@nixpkgs.nixlore.dev>
References: <404038@nixpkgs.nixlore.dev> <404038.rc2072597893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404038#discussion_r2072644767
X-GitHub-Login: Emiliaaah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/finalmouse-udev-rules/package.nix b/pkgs/by-name/fi/finalmouse-udev-rules/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    install -Dpm644 $src/99-finalmouse.rules $out/lib/udev/rules.d/99-finalmouse.rules
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/teamfinalmouse/xpanel-linux-permissions";
> +    description = "udev rules that give NixOS permission to communicate with Finalmouse mice";
> +    platforms = platforms.linux;
> +    license = "unknown";

I've opened an issue about this upstream [here](https://github.com/teamfinalmouse/xpanel-linux-permissions/issues/3)
