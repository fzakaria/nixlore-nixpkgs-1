From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itsycal: init at 0.15.3
Date: Tue, 26 Mar 2024 18:44:21 +0000
Message-ID: <299257.rc1539908385@nixpkgs.nixlore.dev>
In-Reply-To: <299257.patch.230b7b808cbf@nixpkgs.nixlore.dev>
References: <299257@nixpkgs.nixlore.dev> <299257.patch.230b7b808cbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299257#discussion_r1539908385
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/itsycal/default.nix b/pkgs/os-specific/darwin/itsycal/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "itsycal";
> +  version = "0.15.3";
> +
> +  src = fetchurl {
> +    url = "https://web.archive.org/web/20240326164201/https://itsycal.s3.amazonaws.com/Itsycal.zip";

They have versioned download links:

`https://itsycal.s3.amazonaws.com/Itsycal-<MAJOR.MINOR.PATCH>.zip`

Source:
[1] https://formulae.brew.sh/cask/itsycal#default
[2] https://formulae.brew.sh/api/cask/itsycal.json
