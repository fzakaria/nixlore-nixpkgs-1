From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hypridle: init at 0.1.0, hyprlang: 0.3.2 -> 0.4.0
Date: Sun, 18 Feb 2024 19:22:58 +0000
Message-ID: <289630.rc1493828952@nixpkgs.nixlore.dev>
In-Reply-To: <289630.patch.63b1d34b9db0@nixpkgs.nixlore.dev>
References: <289630@nixpkgs.nixlore.dev> <289630.patch.63b1d34b9db0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289630#discussion_r1493828952
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprlang/package.nix b/pkgs/by-name/hy/hyprlang/package.nix
> @@ -1,30 +1,32 @@
> [...]
> -  meta = with lib; {
> -    homepage = "https://github.com/hyprwm/hyprlang";
> +  meta = {
>      description = "The official implementation library for the hypr config language";
> -    license = licenses.gpl3Plus;
> -    platforms = platforms.linux;
> +    homepage = "https://github.com/hyprwm/hyprlang";
> +    license = lib.licenses.gpl3Only;

License shouldn't be changed either.
