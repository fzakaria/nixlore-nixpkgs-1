From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp_202401: 20240116.0 -> 20240116.1
Date: Tue, 13 Feb 2024 07:49:33 +0000
Message-ID: <288469.rc1487351597@nixpkgs.nixlore.dev>
In-Reply-To: <288469.patch.f1fba94949ab@nixpkgs.nixlore.dev>
References: <288469@nixpkgs.nixlore.dev> <288469.patch.f1fba94949ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288469#discussion_r1487351597
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/abseil-cpp/202401.nix b/pkgs/development/libraries/abseil-cpp/202401.nix
> @@ -9,13 +9,13 @@
> [...]
> +  version = "20240116.1";
>  
>    src = fetchFromGitHub {
>      owner = "abseil";
>      repo = "abseil-cpp";
>      rev = "refs/tags/${finalAttrs.version}";
> -    hash = "sha256-HtJh2oYGx87bNT6Ll3WLeYPPxH1f9JwVqCXGErykGnE=";
> +    hash = "";

This doesn't look right.
