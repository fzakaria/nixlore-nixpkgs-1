From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunshine: 0.22.2 -> 0.23.0
Date: Mon, 15 Apr 2024 12:13:15 +0000
Message-ID: <304252.rc1565684315@nixpkgs.nixlore.dev>
In-Reply-To: <304252.patch.c230c3ecc26a@nixpkgs.nixlore.dev>
References: <304252@nixpkgs.nixlore.dev> <304252.patch.c230c3ecc26a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304252#discussion_r1565684315
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sunshine/default.nix b/pkgs/servers/sunshine/default.nix
> @@ -85,6 +86,7 @@ stdenv'.mkDerivation rec {
>    nativeBuildInputs = [
>      cmake
>      pkg-config
> +    python3

Needed for tests.
