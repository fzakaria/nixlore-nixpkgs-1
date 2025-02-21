From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: 4.9.0 -> 4.11.0
Date: Fri, 21 Feb 2025 13:34:46 +0000
Message-ID: <374246.rc1965485441@nixpkgs.nixlore.dev>
In-Reply-To: <374246.rc1959541621@nixpkgs.nixlore.dev>
References: <374246@nixpkgs.nixlore.dev> <374246.rc1959541621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374246#discussion_r1965485441
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -140,16 +140,16 @@ let
>      src = fetchFromGitHub {
>        owner = "opencv";
>        repo = "opencv_3rdparty";
> -      rev = "0cc4aa06bf2bef4b05d237c69a5a96b9cd0cb85a";
> -      hash = "sha256-/kHivOgCkY9YdcRRaVgytXal3ChE9xFfGAB0CfFO5ec=";
> +      rev = "7f55c0c26be418d494615afca15218566775c725";
> +      hash = "";

Well, we could use a `if` or `mkIf` construct to change the hash according to the plateform, but we'd need a contributor with a mac to test (I don't have that :-/).
