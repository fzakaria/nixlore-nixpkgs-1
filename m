From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c3c: 0.6.6 -> 0.7.0
Date: Tue, 01 Apr 2025 20:24:14 +0000
Message-ID: <394608.rc2023627484@nixpkgs.nixlore.dev>
In-Reply-To: <394608.rc2021271355@nixpkgs.nixlore.dev>
References: <394608@nixpkgs.nixlore.dev> <394608.rc2021271355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394608#discussion_r2023627484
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

And you would need to use the same attribute name `hucancode` here. Who are luc65r and vssukharev?
