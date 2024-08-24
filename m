From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: replace all pytest-cov patching outside of pythonPackages with pytest-cov-stub
Date: Sat, 24 Aug 2024 00:17:43 +0000
Message-ID: <336777.rc1729624620@nixpkgs.nixlore.dev>
In-Reply-To: <336777.patch.ca355f14c813@nixpkgs.nixlore.dev>
References: <336777@nixpkgs.nixlore.dev> <336777.patch.ca355f14c813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336777#discussion_r1729624620
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/zfs-replicate/default.nix b/pkgs/tools/backup/zfs-replicate/default.nix
> @@ -19,17 +19,14 @@ buildPythonApplication rec {
> [...]
>    nativeBuildInputs = [
>      poetry-core
>    ];
>  
>    nativeCheckInputs = [
>      pytestCheckHook
>      hypothesis
> +    pytest-cov-stub

not passed into the function
