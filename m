From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.patchpy: init at 2.0.4
Date: Mon, 17 Mar 2025 22:56:33 +0000
Message-ID: <317377.rc1999794143@nixpkgs.nixlore.dev>
In-Reply-To: <317377.rc1899200922@nixpkgs.nixlore.dev>
References: <317377@nixpkgs.nixlore.dev> <317377.rc1899200922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317377#discussion_r1999794143
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/patchpy/default.nix b/pkgs/development/python-modules/patchpy/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  build-system = [ hatchling ];
> +
> +  dependencies = [ more-itertools ];
> +
> +  pythonImportsCheck = [ "patchpy" ];
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  meta = {

This binary is not exposed
