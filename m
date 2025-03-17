From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edirect: init at 23.6.20250307
Date: Mon, 17 Mar 2025 18:13:11 +0000
Message-ID: <390723.rc1999367348@nixpkgs.nixlore.dev>
In-Reply-To: <390723.patch.66ee88f1d31d@nixpkgs.nixlore.dev>
References: <390723@nixpkgs.nixlore.dev> <390723.patch.66ee88f1d31d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390723#discussion_r1999367348
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edirect/package.nix b/pkgs/by-name/ed/edirect/package.nix
> @@ -0,0 +1,155 @@
> [...]
> +  zlib,
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "edirect";
> +  version = "1.0.0";
> +  src = fetchurl {
> +    url = "https://ftp.ncbi.nlm.nih.gov/entrez/entrezdirect/edirect.tar.gz";
> +    sha256 = "0kxli2m1zn5s64qzw6446p451pf12rb2nlrf3m1v9ghppcszcily";

Use the newer `hash = "sha256-xxx"`
- #325892
