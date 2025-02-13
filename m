From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pykickstart: init at 3.62
Date: Thu, 13 Feb 2025 08:43:00 +0000
Message-ID: <381653.rc1954061032@nixpkgs.nixlore.dev>
In-Reply-To: <381653.patch.893c19197383@nixpkgs.nixlore.dev>
References: <381653@nixpkgs.nixlore.dev> <381653.patch.893c19197383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381653#discussion_r1954061032
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pykickstart/package.nix b/pkgs/by-name/py/pykickstart/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    gettext
> +    git
> +  ];
> +
> +  meta = {
> +    description = "Pykickstart is a Python 2 and Python 3 library consisting of a data representation of kickstart files, a parser to read files into that representation, and a writer to generate kickstart files.";

This description is too long and does not comply with the guidelines:
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description

Please, rephrase it.
