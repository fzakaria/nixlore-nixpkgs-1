From: "proglottis" <proglottis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] par2cmdline-turbo: init at 1.1.1
Date: Tue, 07 Nov 2023 08:35:37 +0000
Message-ID: <264706.rc1384552121@nixpkgs.nixlore.dev>
In-Reply-To: <264706.rc1380568942@nixpkgs.nixlore.dev>
References: <264706@nixpkgs.nixlore.dev> <264706.rc1380568942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264706#discussion_r1384552121
X-GitHub-Login: proglottis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/par2cmdline-turbo/default.nix b/pkgs/tools/networking/par2cmdline-turbo/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/animetosho/par2cmdline-turbo";
> +    description = "par2cmdline × ParPar: speed focused par2cmdline fork";
> +    license = licenses.gpl2Plus;
> +    maintainers = [ ];

Added
