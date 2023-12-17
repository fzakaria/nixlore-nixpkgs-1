From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pgadmin4: 7.7 -> 8.1
Date: Sun, 17 Dec 2023 19:53:15 +0000
Message-ID: <269432.rc1429253151@nixpkgs.nixlore.dev>
In-Reply-To: <269432.rc1412831993@nixpkgs.nixlore.dev>
References: <269432@nixpkgs.nixlore.dev> <269432.rc1412831993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269432#discussion_r1429253151
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
> @@ -115,16 +61,8 @@ pythonPackages.buildPythonApplication rec {
>      substituteInPlace docs/en_US/contributions.rst \
>        --replace "code_snippets" ""
>      patchShebangs .

Hi Sandro, I'm not sure what you mean?
