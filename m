From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages.smtml: init at 0.7.0
Date: Tue, 10 Jun 2025 19:59:07 +0000
Message-ID: <414281.rc2138672722@nixpkgs.nixlore.dev>
In-Reply-To: <414281.patch.eec273f625a7@nixpkgs.nixlore.dev>
References: <414281@nixpkgs.nixlore.dev> <414281.patch.eec273f625a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414281#discussion_r2138672722
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/pyml/default.nix b/pkgs/development/ocaml-modules/pyml/default.nix
> @@ -18,6 +19,10 @@ buildDunePackage rec {
>      sha256 = "sha256-0Yy5T/S3Npwt0XJmEsdXGg5AXYi9vV9UG9nMSzz/CEc=";
>    };
>  
> +  nativeBuildInputs = [
> +    writableTmpDirAsHomeHook
> +  ];
> +

How does this fix anything? What is the issue? I suggest that you try to address it in a different PR.
