From: "JollyDevelopment" <JollyDevelopment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] interstellar: init at 0.9.3
Date: Mon, 01 Sep 2025 14:03:41 +0000
Message-ID: <416560.rc2314054779@nixpkgs.nixlore.dev>
In-Reply-To: <416560.rc2313944111@nixpkgs.nixlore.dev>
References: <416560@nixpkgs.nixlore.dev> <416560.rc2313944111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416560#discussion_r2314054779
X-GitHub-Login: JollyDevelopment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/interstellar/package.nix b/pkgs/by-name/in/interstellar/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  };
> +
> +  pubspecLock = lib.importJSON ./pubspec.lock.json;
> +
> +  buildInputs = [
> +    imagemagick
> +    libass
> +    mpv

added, test build worked, committed
