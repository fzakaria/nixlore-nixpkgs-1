From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcap: init at 2.0
Date: Sun, 04 Feb 2024 11:56:43 +0000
Message-ID: <282133.rc1477296361@nixpkgs.nixlore.dev>
In-Reply-To: <282133.rc1477063498@nixpkgs.nixlore.dev>
References: <282133@nixpkgs.nixlore.dev> <282133.rc1477063498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282133#discussion_r1477296361
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastcap/package.nix b/pkgs/by-name/fa/fastcap/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    texliveMedium
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace ./doc/Makefile \
> +      --replace '/bin/rm' 'rm'
> +
> +    for f in "doc/*.tex" ; do

I would suggest a patch to the upstream, but I believe they are not updating it anymore.
