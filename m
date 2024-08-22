From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] installShellFiles: rework and add installBin function
Date: Thu, 22 Aug 2024 12:25:21 +0000
Message-ID: <332612.rc1726958064@nixpkgs.nixlore.dev>
In-Reply-To: <332612.rc1715967407@nixpkgs.nixlore.dev>
References: <332612@nixpkgs.nixlore.dev> <332612.rc1715967407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332612#discussion_r1726958064
X-GitHub-Login: SuperSandro2000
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

Probably to also build them for darwin.
