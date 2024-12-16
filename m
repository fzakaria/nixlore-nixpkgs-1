From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] hyprlang: 0.5.2 -> 0.6.0; hyprgraphics: init at 0.1.1; hyprpaper: 0.7.1 -> 0.7.2; xdg-desktop-portal: 1.3.6 -> 1.3.8
Date: Mon, 16 Dec 2024 15:26:35 +0000
Message-ID: <365295.rc1887017894@nixpkgs.nixlore.dev>
In-Reply-To: <365295.rc1885482422@nixpkgs.nixlore.dev>
References: <365295@nixpkgs.nixlore.dev> <365295.rc1885482422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365295#discussion_r1887017894
X-GitHub-Login: fufexan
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

Would've been nice, but we'll leave that for next update.
