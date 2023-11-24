From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] serious-sans: init at unstable-2023-09-04
Date: Fri, 24 Nov 2023 07:44:41 +0000
Message-ID: <269519.rc1404033332@nixpkgs.nixlore.dev>
In-Reply-To: <269519.rc1403988359@nixpkgs.nixlore.dev>
References: <269519@nixpkgs.nixlore.dev> <269519.rc1403988359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269519#discussion_r1404033332
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serious-sans/package.nix b/pkgs/by-name/se/serious-sans/package.nix
> @@ -0,0 +1,33 @@
> +{ stdenvNoCC
> +, lib
> +, fetchFromGitHub
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "serious-sans";
> +  version = "a23f2b3";

Fixed, thank you!
