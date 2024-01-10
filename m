From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] likwid: init at 5.3.0
Date: Wed, 10 Jan 2024 12:38:30 +0000
Message-ID: <280017.rc1447332033@nixpkgs.nixlore.dev>
In-Reply-To: <280017.patch.f07c5f825635@nixpkgs.nixlore.dev>
References: <280017@nixpkgs.nixlore.dev> <280017.patch.f07c5f825635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280017#discussion_r1447332033
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/likwid/package.nix b/pkgs/by-name/li/likwid/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with lib; {
> +    homepage = "https://hpc.fau.de/research/tools/likwid/";
> +    description = "LIKWID Performance Tools";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.vbgl ];

mainProgram?
