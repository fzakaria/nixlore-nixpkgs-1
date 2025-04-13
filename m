From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adios2: init at 2.10.2
Date: Sun, 13 Apr 2025 15:05:08 +0000
Message-ID: <396703.rc2041143830@nixpkgs.nixlore.dev>
In-Reply-To: <396703.rc2041140922@nixpkgs.nixlore.dev>
References: <396703@nixpkgs.nixlore.dev> <396703.rc2041140922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396703#discussion_r2041143830
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adios2/package.nix b/pkgs/by-name/ad/adios2/package.nix
> @@ -0,0 +1,150 @@
> [...]
> +  nativeInstallCheckInputs = lib.optionals pythonSupport [
> +    python3Packages.pythonImportsCheckHook
> +    python3Packages.pytestCheckHook
> +  ];
> +
> +  postFixup = ''
> +    patchShebangs $out/bin
> +  '';

yes, redundant
