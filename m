From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isle-portable: init at 0-unstable-2025-06-23
Date: Wed, 25 Jun 2025 20:40:39 +0000
Message-ID: <419421.rc2167591730@nixpkgs.nixlore.dev>
In-Reply-To: <419421.rc2165071587@nixpkgs.nixlore.dev>
References: <419421@nixpkgs.nixlore.dev> <419421.rc2165071587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419421#discussion_r2167591730
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isle-portable/package.nix b/pkgs/by-name/is/isle-portable/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
> +
> +  meta = {
> +    description = "A portable version of LEGO Island (Version 1.1, English) based on the isle decompilation project.";
> +    homepage = "https://github.com/isledecomp/isle-portable";
> +    license = lib.licenses.unfree;

I am unsure either, I'm somewhat unaware of the legal concerns of this and I'm not sure where to go from here in regards to licensing. It is abandonware, but still under copyright, so I don't know.
