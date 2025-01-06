From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Mon, 06 Jan 2025 03:50:00 +0000
Message-ID: <309327.rc1903622278@nixpkgs.nixlore.dev>
In-Reply-To: <309327.rc1903326377@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev> <309327.rc1903326377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#discussion_r1903622278
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olympus/package.nix b/pkgs/by-name/ol/olympus/package.nix
> @@ -0,0 +1,153 @@
> [...]
> +    pname = "olympus-miniinstaller-fhs";
> +    inherit version;
> +    targetPkgs =
> +      pkgs:
> +      (with pkgs; [
> +        icu
> +        openssl
> +        dotnet-runtime # Without this, MiniInstaller will install dotnet itself.

Ah, I see, but somehow the `piton-runtime` dir is still populated.
