From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdftricks: init at 0.4.1
Date: Sun, 02 Feb 2025 19:32:49 +0000
Message-ID: <378896.rc1938561460@nixpkgs.nixlore.dev>
In-Reply-To: <378896.rc1938560255@nixpkgs.nixlore.dev>
References: <378896@nixpkgs.nixlore.dev> <378896.rc1938560255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378896#discussion_r1938561460
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdftricks/package.nix b/pkgs/by-name/pd/pdftricks/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    meson
> +    pkg-config
> +    vala
> +    wrapGAppsHook3
> +    ninja
> +    cmake

True, I removed it, it seems like it is not needed to build the application.
