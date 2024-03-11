From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rep-grep: init at 0-unstable-2024-02-06
Date: Mon, 11 Mar 2024 02:15:34 +0000
Message-ID: <294896.rc1519069924@nixpkgs.nixlore.dev>
In-Reply-To: <294896.rc1519069501@nixpkgs.nixlore.dev>
References: <294896@nixpkgs.nixlore.dev> <294896.rc1519069501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294896#discussion_r1519069924
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rep-grep/package.nix b/pkgs/by-name/re/rep-grep/package.nix
> @@ -0,0 +1,26 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "rep-grep";
> +  version = "unstable-2024-02-06";

Dang it, `nix-init`, you misled me.
