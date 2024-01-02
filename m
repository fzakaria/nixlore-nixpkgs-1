From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backgroundremover: init at 0.2.6
Date: Tue, 02 Jan 2024 23:20:45 +0000
Message-ID: <277394.rc1439940393@nixpkgs.nixlore.dev>
In-Reply-To: <277394.rc1437948522@nixpkgs.nixlore.dev>
References: <277394@nixpkgs.nixlore.dev> <277394.rc1437948522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277394#discussion_r1439940393
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hsh/default.nix b/pkgs/development/python-modules/hsh/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +, commandlines
> +, unittestCheckHook
> +, pexpect
> +, naked
> +, nix-update-script
> +}:
> +
> +buildPythonPackage rec {

backgroundremover is both.  The primitives are exposed to use in other stuff
