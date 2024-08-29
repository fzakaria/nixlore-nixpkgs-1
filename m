From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-restart: init at 0.2.0
Date: Thu, 29 Aug 2024 02:21:31 +0000
Message-ID: <337887.rc1735483454@nixpkgs.nixlore.dev>
In-Reply-To: <337887.patch.9a2f97a16b2a@nixpkgs.nixlore.dev>
References: <337887@nixpkgs.nixlore.dev> <337887.patch.9a2f97a16b2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337887#discussion_r1735483454
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-restart/package.nix b/pkgs/by-name/wl/wl-restart/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    cmake
> +    installShellFiles
> +  ];
> +
> +  meta = {
> +    description = "wl-restart is a simple tool that restarts your compositor when it crashes.";
> +    homepage = "https://github.com/Ferdi265/wl-restart";
> +    license = lib.licenses.gpl3Only;

https://github.com/Ferdi265/wl-restart/blob/abf94ba0c8ee4dcac7260290e3302427866b1d61/README.md?plain=1#L87
