From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmscon: fix virtual terminal logout bug
Date: Sun, 16 Feb 2025 00:18:25 +0000
Message-ID: <381512.rc1957214041@nixpkgs.nixlore.dev>
In-Reply-To: <381512.rc1957196358@nixpkgs.nixlore.dev>
References: <381512@nixpkgs.nixlore.dev> <381512.rc1957196358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381512#discussion_r1957214041
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/km/kmscon/package.nix b/pkgs/by-name/km/kmscon/package.nix
> @@ -63,6 +63,11 @@ stdenv.mkDerivation rec {
>        url = "https://github.com/Aetf/kmscon/commit/b65f4269b03de580923ab390bde795e7956b633f.patch";
>        sha256 = "sha256-ngflPwmNMM/2JzhV+hHiH3efQyoSULfqEywzWox9iAQ=";
>      })
> +    (fetchpatch {

Just needs a link to the actual PR.
