From: "dibenzepin" <dibenzepin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] text-engine: 0.1.1 -> 0.1.1-unstable-2024-09-16
Date: Sun, 29 Dec 2024 11:12:28 +0000
Message-ID: <369058.rc1899110744@nixpkgs.nixlore.dev>
In-Reply-To: <369058.patch.25ba6fc46300@nixpkgs.nixlore.dev>
References: <369058@nixpkgs.nixlore.dev> <369058.patch.25ba6fc46300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369058#discussion_r1899110744
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/text-engine/package.nix b/pkgs/by-name/te/text-engine/package.nix
> @@ -40,19 +34,19 @@ stdenv.mkDerivation rec {
>    ];
>  
>    buildInputs = [
> -    libadwaita
>      json-glib

would it make sense to apply https://github.com/mjakeman/text-engine/pull/42/ as a patch and remove json-glib?
