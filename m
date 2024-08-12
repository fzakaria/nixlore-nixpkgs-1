From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quodlibet: fix build; python.senf: init at 1.5.0
Date: Mon, 12 Aug 2024 15:02:17 +0000
Message-ID: <333086.rc1713952349@nixpkgs.nixlore.dev>
In-Reply-To: <333086.patch.5ef3c4fbb94a@nixpkgs.nixlore.dev>
References: <333086@nixpkgs.nixlore.dev> <333086.patch.5ef3c4fbb94a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333086#discussion_r1713952349
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/quodlibet/default.nix b/pkgs/applications/audio/quodlibet/default.nix
> @@ -46,7 +45,7 @@
>    xvfb-run,
>  }:
>  
> -python3.pkgs.buildPythonApplication rec {
> +python3.pkgs.buildPythonApplication {
>    pname = "quodlibet${tag}";
>    version = "4.6.0";

Probably lost the version update to "unstable-<date>" in the rebase?
