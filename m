From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] installShellFiles: rework and add installBin function
Date: Tue, 13 Aug 2024 21:47:59 +0000
Message-ID: <332612.rc1715968353@nixpkgs.nixlore.dev>
In-Reply-To: <332612.patch.98e9fbb530d5@nixpkgs.nixlore.dev>
References: <332612@nixpkgs.nixlore.dev> <332612.patch.98e9fbb530d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332612#discussion_r1715968353
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/installShellFiles/tests/install-manpage-outputs.nix b/pkgs/by-name/in/installShellFiles/tests/install-manpage-outputs.nix
> @@ -0,0 +1,36 @@
> +{
> +  lib,
> +  installShellFiles,
> +  runCommandLocal,
> +}:
> +
> +runCommandLocal "install-shell-files--install-manpage-outputs"

This test in particular would be well served to use `testers.testEqualContents`.
