From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itsycal: init at 0.15.3
Date: Tue, 26 Mar 2024 19:12:30 +0000
Message-ID: <299257.rc1539956005@nixpkgs.nixlore.dev>
In-Reply-To: <299257.rc1539908385@nixpkgs.nixlore.dev>
References: <299257@nixpkgs.nixlore.dev> <299257.rc1539908385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299257#discussion_r1539956005
X-GitHub-Login: 4evy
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

Fixed
