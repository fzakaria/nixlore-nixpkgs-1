From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restate: cleanup, modernize
Date: Sat, 12 Apr 2025 12:31:58 +0000
Message-ID: <398126.rc2040647890@nixpkgs.nixlore.dev>
In-Reply-To: <398126.rc2040646286@nixpkgs.nixlore.dev>
References: <398126@nixpkgs.nixlore.dev> <398126.rc2040646286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398126#discussion_r2040647890
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/restate/package.nix b/pkgs/by-name/re/restate/package.nix
> @@ -33,36 +41,35 @@ rustPlatform.buildRustPackage rec {
>      PROTOC = lib.getExe protobuf;
>      PROTOC_INCLUDE = "${protobuf}/include";
>  
> -    VERGEN_GIT_COMMIT_DATE = "2024-12-23";
> -    VERGEN_GIT_SHA = "v${version}";
> +    VERGEN_GIT_SHA = "v${finalAttrs.version}";

They already are ;)
