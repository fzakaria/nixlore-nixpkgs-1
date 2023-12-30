From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] templ: init at 0.2.476
Date: Sat, 30 Dec 2023 02:21:15 +0000
Message-ID: <275851.rc1438459164@nixpkgs.nixlore.dev>
In-Reply-To: <275851.patch.db43374d324c@nixpkgs.nixlore.dev>
References: <275851@nixpkgs.nixlore.dev> <275851.patch.db43374d324c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275851#discussion_r1438459164
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/templ/default.nix b/pkgs/development/tools/templ/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A language for writing HTML user interfaces in Go";
> +    homepage = "https://templ.guide/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];

If you're willing to maintain this package, you can add yourself to the maintainers list by

1. Adding yourself to `maintainers/maintainer-list.nix` on a separate commit like `maintainers: add luleyleo`
2. Add yourself to the list here.

Otherwise, feel free to add me (`nevivurn`) as a maintainer.
