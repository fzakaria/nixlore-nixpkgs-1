From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pgadmin4: 7.7 -> 8.1
Date: Sun, 17 Dec 2023 20:05:26 +0000
Message-ID: <269432.rc1429261487@nixpkgs.nixlore.dev>
In-Reply-To: <269432.rc1412831993@nixpkgs.nixlore.dev>
References: <269432@nixpkgs.nixlore.dev> <269432.rc1412831993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269432#discussion_r1429261487
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
> @@ -115,16 +61,8 @@ pythonPackages.buildPythonApplication rec {
>      substituteInPlace docs/en_US/contributions.rst \
>        --replace "code_snippets" ""
>      patchShebangs .

Replace `.` with specific folders if possible.
