From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] par2cmdline-turbo: init at 1.1.1
Date: Thu, 02 Nov 2023 17:37:20 +0000
Message-ID: <264706.rc1380568942@nixpkgs.nixlore.dev>
In-Reply-To: <264706.r1710920682@nixpkgs.nixlore.dev>
References: <264706@nixpkgs.nixlore.dev> <264706.r1710920682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264706#discussion_r1380568942
X-GitHub-Login: Lurkki14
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

You need to add yourself as a maintainer https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
