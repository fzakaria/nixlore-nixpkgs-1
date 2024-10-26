From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-import-id: refactor and move to pkgs/by-name
Date: Sat, 26 Oct 2024 20:25:50 +0000
Message-ID: <350322.rc1817923932@nixpkgs.nixlore.dev>
In-Reply-To: <350322.rc1814815093@nixpkgs.nixlore.dev>
References: <350322@nixpkgs.nixlore.dev> <350322.rc1814815093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350322#discussion_r1817923932
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/ssh-import-id/package.nix b/pkgs/by-name/ss/ssh-import-id/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  extraHandlers ? [ ],
> +  fetchgit,
> +  installShellFiles,
> +  makeWrapper,
> +  python3Packages,
> +}:
> +
> +python3Packages.buildPythonApplication rec {

Wait, i confused things. I was reviewing as if this was a python-module but this is outside of pkgs/development/python-modules so buildPythonApplication should be fine. my bad.
