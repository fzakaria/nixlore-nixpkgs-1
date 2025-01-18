From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bs-manager: init at 1.5.2
Date: Sat, 18 Jan 2025 01:29:22 +0000
Message-ID: <372403.rc1920921853@nixpkgs.nixlore.dev>
In-Reply-To: <372403.rc1915490048@nixpkgs.nixlore.dev>
References: <372403@nixpkgs.nixlore.dev> <372403.rc1915490048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372403#discussion_r1920921853
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/bs-manager/package.nix b/pkgs/by-name/bs/bs-manager/package.nix
> @@ -0,0 +1,173 @@
> [...]
> +    openssl.dev
> +    wrapGAppsHook3
> +  ];
> +
> +  buildInputs = [
> +    dpkg
> +    ffmpeg
> +    openssl.dev

I don't actually remember why, that must have been added during my sleep deprived state of trying to get this working
