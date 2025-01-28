From: "cything" <cything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schismtracker: 20240809 -> 20241226
Date: Tue, 28 Jan 2025 09:31:20 +0000
Message-ID: <374726.rc1931814582@nixpkgs.nixlore.dev>
In-Reply-To: <374726.rc1931802888@nixpkgs.nixlore.dev>
References: <374726@nixpkgs.nixlore.dev> <374726.rc1931802888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374726#discussion_r1931814582
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/schismtracker/default.nix b/pkgs/applications/audio/schismtracker/default.nix
> @@ -9,17 +9,19 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "schismtracker";
> -  version = "20240809";
> +  version = "20241226";
>  
>    src = fetchFromGitHub {
>      owner = pname;
>      repo = pname;

done. thanks for the review!
