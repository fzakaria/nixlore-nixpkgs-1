From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] installShellFiles: rework and add installBin function
Date: Wed, 14 Aug 2024 01:08:39 +0000
Message-ID: <332612.rc1716169575@nixpkgs.nixlore.dev>
In-Reply-To: <332612.rc1715967407@nixpkgs.nixlore.dev>
References: <332612@nixpkgs.nixlore.dev> <332612.rc1715967407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332612#discussion_r1716169575
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/installShellFiles/tests/install-manpage.nix b/pkgs/by-name/in/installShellFiles/tests/install-manpage.nix
> @@ -0,0 +1,23 @@
> [...]
> +  installShellFiles,
> +  runCommandLocal,
> +}:
> +
> +runCommandLocal "install-shell-files--install-manpage"
> +  {
> +    nativeBuildInputs = [ installShellFiles ];
> +    meta.platforms = lib.platforms.all;

I merely kept what is there before.
