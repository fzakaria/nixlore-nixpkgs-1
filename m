From: "LennyPenny" <LennyPenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxpwa: init at 2.11.1
Date: Mon, 20 Nov 2023 12:57:43 +0000
Message-ID: <263404.rc1399165434@nixpkgs.nixlore.dev>
In-Reply-To: <263404.rc1398472674@nixpkgs.nixlore.dev>
References: <263404@nixpkgs.nixlore.dev> <263404.rc1398472674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263404#discussion_r1399165434
X-GitHub-Login: LennyPenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/firefoxpwa/default.nix b/pkgs/tools/networking/firefoxpwa/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +      --prefix LD_LIBRARY_PATH ':' "$libs" \
> +      --suffix-each GTK_PATH ':' "$gtk_modules"
> +  '';
> +
> +  passthru.tests.firefoxpwa = nixosTests.firefoxpwa;
> +
> +  meta = with lib; {
> +    description = "A tool to install, manage and use Progressive Web Apps (PWAs) in Mozilla Firefox";

maybe there should be a nixos option like `tools.firefoxpwa.enable`?
