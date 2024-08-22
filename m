From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] installShellFiles: rework and add installBin function
Date: Thu, 22 Aug 2024 14:22:15 +0000
Message-ID: <332612.rc1727158726@nixpkgs.nixlore.dev>
In-Reply-To: <332612.rc1726965459@nixpkgs.nixlore.dev>
References: <332612@nixpkgs.nixlore.dev> <332612.rc1726965459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332612#discussion_r1727158726
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/installShellFiles.section.md b/doc/hooks/installShellFiles.section.md
> @@ -1,16 +1,72 @@
> [...]
> +
> +### Example Usage {#installshellfiles-installmanpage-exampleusage}
> +
> +```nix
> +{
> +  nativeBuildInputs = [ installShellFiles ];
> +  postInstall = ''
> +    mv fromsea.3 delmar.3

To simulate cases where the manpage name is not suitable. E. G. nawk names its manpage as `awk.1`.
