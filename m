From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debos: init at 1.1.5
Date: Tue, 11 Mar 2025 13:02:58 +0000
Message-ID: <376345.rc1989221685@nixpkgs.nixlore.dev>
In-Reply-To: <376345.patch.c80bf390bf7b@nixpkgs.nixlore.dev>
References: <376345@nixpkgs.nixlore.dev> <376345.patch.c80bf390bf7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376345#discussion_r1989221685
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/debos/package.nix b/pkgs/by-name/de/debos/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  version = "1.1.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "go-debos";
> +    repo = "debos";
> +    rev = "e5100810da9a0aa3e0ad4c11c71be73a224e3c60";
> +    hash = "sha256-WK0C5Qned3z5AbRFfk4RuM8ZrUAmCRstBtgNbZeY3/Y=";
> +  };

You seem to want top package `1.1.4-unstable-2025-02-18`. Why not `1.1.4` directly? Please explain the reason in a comment.
Also, if you want to package this unstable version, you need to set the `version` attribute accordingly.
