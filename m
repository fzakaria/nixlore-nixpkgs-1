From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bk: init at 0.6.0
Date: Sun, 12 Nov 2023 20:16:07 +0000
Message-ID: <266324.rc1390474881@nixpkgs.nixlore.dev>
In-Reply-To: <266324.patch.c772d9c64563@nixpkgs.nixlore.dev>
References: <266324@nixpkgs.nixlore.dev> <266324.patch.c772d9c64563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266324#discussion_r1390474881
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bk/bk/package.nix b/pkgs/by-name/bk/bk/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  postInstall = ''
> +    installManPage bk.?
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/aeosynth/bk";
> +    description = "a terminal epud reader written in rust";

1. We normally start the desc with a capital letter
2. epud -> epub
