From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apkeditor: init at 1.4.1
Date: Sat, 26 Oct 2024 17:50:49 +0000
Message-ID: <349470.rc1817897410@nixpkgs.nixlore.dev>
In-Reply-To: <349470.rc1816066456@nixpkgs.nixlore.dev>
References: <349470@nixpkgs.nixlore.dev> <349470.rc1816066456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349470#discussion_r1817897410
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

I thought they have to be in `nativeBuildInputs` to tell nix that they needs to be built before building `apkeditor` and that they are not needed once `apkeditor` is already built.
