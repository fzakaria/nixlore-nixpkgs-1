From: "proglottis" <proglottis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] par2cmdline-turbo: init at 1.1.1
Date: Wed, 10 Jan 2024 18:37:16 +0000
Message-ID: <264706.rc1447781024@nixpkgs.nixlore.dev>
In-Reply-To: <264706.rc1447725122@nixpkgs.nixlore.dev>
References: <264706@nixpkgs.nixlore.dev> <264706.rc1447725122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264706#discussion_r1447781024
X-GitHub-Login: proglottis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/par2cmdline-turbo/package.nix b/pkgs/by-name/pa/par2cmdline-turbo/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/animetosho/par2cmdline-turbo";
> +    description = "par2cmdline × ParPar: speed focused par2cmdline fork";
> +    license = licenses.gpl2Plus;
> +    maintainers = [ maintainers.proglottis ];
> +    platforms = platforms.all;

Added
