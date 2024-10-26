From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apkeditor: init at 1.4.1
Date: Sat, 26 Oct 2024 17:54:31 +0000
Message-ID: <349470.rc1817897806@nixpkgs.nixlore.dev>
In-Reply-To: <349470.rc1816066456@nixpkgs.nixlore.dev>
References: <349470@nixpkgs.nixlore.dev> <349470.rc1816066456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349470#discussion_r1817897806
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apkeditor/package.nix b/pkgs/by-name/ap/apkeditor/package.nix
> @@ -0,0 +1,164 @@
> [...]
> +        hash = "sha256-a72j9qGjJXnTFeqLez2rhBSArFVYCX+Xs7NQd8CY5Yk=";
> +      };
> +
> +      nativeBuildInputs = [
> +        gradle
> +        arsclib
> +        smali
> +        jcommand

Do you mean that as long as `${arsclib}` is in a string, `arsclib` will be built? So, if I use `${lib.getExe makeWrapper}`, I don't need `makeWrapper` in `nativeBuildInputs` either?
