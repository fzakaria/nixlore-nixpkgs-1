From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hello-cpp: init
Date: Sun, 07 Jul 2024 14:04:19 +0000
Message-ID: <324905.rc1667701354@nixpkgs.nixlore.dev>
In-Reply-To: <324905.patch.f2603c72fbdd@nixpkgs.nixlore.dev>
References: <324905@nixpkgs.nixlore.dev> <324905.patch.f2603c72fbdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324905#discussion_r1667701354
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hello-cpp/package.nix b/pkgs/by-name/he/hello-cpp/package.nix
> @@ -0,0 +1,11 @@
> [...]
> +  ninja,
> +  stdenv,
> +}:
> +
> +stdenv.mkDerivation {
> +  name = "hello-cpp";
> +  src = ./src;
> +  nativeBuildInputs = [ cmake ninja ];

We may still want a meta attribute, see https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/he/hello/package.nix#L45 (at least `description`, `mainProgram`, `maintainers` and `platforms`)
