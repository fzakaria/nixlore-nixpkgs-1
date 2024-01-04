From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-bg: init at unstable-2023-10-10
Date: Thu, 04 Jan 2024 21:28:36 +0000
Message-ID: <266687.rc1442268724@nixpkgs.nixlore.dev>
In-Reply-To: <266687.rc1442246429@nixpkgs.nixlore.dev>
References: <266687@nixpkgs.nixlore.dev> <266687.rc1442246429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266687#discussion_r1442268724
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-bg/package.nix b/pkgs/by-name/co/cosmic-bg/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    wrapProgram $out/bin/cosmic-bg \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [wayland]}"
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/pop-os/cosmic-bg";
> +    description = "Applies Background for the COSMIC Desktop Environment";
> +    license = licenses.gpl3Only;

fixed
