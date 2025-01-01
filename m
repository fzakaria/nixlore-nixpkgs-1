From: "myypo" <myypo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] restate: init at 1.1.6
Date: Wed, 01 Jan 2025 08:56:41 +0000
Message-ID: <367466.rc1900353302@nixpkgs.nixlore.dev>
In-Reply-To: <367466.rc1900303607@nixpkgs.nixlore.dev>
References: <367466@nixpkgs.nixlore.dev> <367466.rc1900303607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367466#discussion_r1900353302
X-GitHub-Login: myypo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/restate/package.nix b/pkgs/by-name/re/restate/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +  cargoHash = "sha256-z7VAKU4bi6pX2z4jCKWDfQt8FFLN7ugnW2LOy6IHz/w=";
> +
> +  env = {
> +    PROTOC = lib.getExe protobuf;
> +    PROTOC_INCLUDE = "${protobuf}/include";
> +
> +    VERGEN_GIT_COMMIT_DATE = "2024-12-23";
> +    VERGEN_GIT_SHA = src.tag;

Makes sense for ergonomics. Force pushed a fix.
