From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c3c: 0.6.6 -> 0.7.0
Date: Mon, 31 Mar 2025 15:29:20 +0000
Message-ID: <394608.rc2021271355@nixpkgs.nixlore.dev>
In-Reply-To: <394608.patch.510482fff015@nixpkgs.nixlore.dev>
References: <394608@nixpkgs.nixlore.dev> <394608.patch.510482fff015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394608#discussion_r2021271355
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c3/c3c/package.nix b/pkgs/by-name/c3/c3c/package.nix
> @@ -1,62 +1,87 @@
> [...]
> -  doInstallCheck = true;
> -
>    meta = with lib; {
>      description = "Compiler for the C3 language";
>      homepage = "https://github.com/c3lang/c3c";
>      license = licenses.lgpl3Only;
>      maintainers = with maintainers; [
> +      luc65r

You also need to add yourself to maintainer-list.nix :)
