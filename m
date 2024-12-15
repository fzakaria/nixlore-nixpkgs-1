From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] hyprlang: 0.5.2 -> 0.6.0; hyprgraphics: init at 0.1.1; hyprpaper: 0.7.1 -> 0.7.2; xdg-desktop-portal: 1.3.6 -> 1.3.8
Date: Sun, 15 Dec 2024 04:12:46 +0000
Message-ID: <365295.rc1885482422@nixpkgs.nixlore.dev>
In-Reply-To: <365295.patch.c9d5661658e6@nixpkgs.nixlore.dev>
References: <365295@nixpkgs.nixlore.dev> <365295.patch.c9d5661658e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365295#discussion_r1885482422
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprgraphics/package.nix b/pkgs/by-name/hy/hyprgraphics/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://github.com/hyprwm/hyprlang";
> +    description = "Official implementation library for the hypr config language";
> +    license = lib.licenses.lgpl3Only;
> +    platforms = lib.platforms.all;
> +    maintainers = with lib.maintainers; [
> +      khaneliman

@fufexan want me to add you in here right away?
