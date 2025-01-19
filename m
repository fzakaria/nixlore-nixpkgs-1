From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fider: init at 0.24.0
Date: Sun, 19 Jan 2025 12:11:31 +0000
Message-ID: <353346.rc1921539679@nixpkgs.nixlore.dev>
In-Reply-To: <353346.rc1921534065@nixpkgs.nixlore.dev>
References: <353346@nixpkgs.nixlore.dev> <353346.rc1921534065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353346#discussion_r1921539679
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fider/server.nix b/pkgs/by-name/fi/fider/server.nix
> @@ -0,0 +1,30 @@
> [...]
> +}:
> +
> +buildGoModule {
> +  inherit version src vendorHash;
> +  pname = "${pname}-server";
> +
> +  patches = [
> +    ./0001-disable-etc-copy.patch

Actually let me have another look at the copy mechanism, I went through the code again just now and wonder if there is a better solution than disabling it... (will report back later)
