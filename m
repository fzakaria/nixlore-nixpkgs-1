From: "damidoug" <damidoug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_spotube:_3.8.3_=E2=86=92_3.9.0_|_add_aarch64-li?= =?utf-8?q?nux_support.?=
Date: Mon, 30 Dec 2024 20:13:05 +0000
Message-ID: <368631.rc1899769849@nixpkgs.nixlore.dev>
In-Reply-To: <368631.rc1899767406@nixpkgs.nixlore.dev>
References: <368631@nixpkgs.nixlore.dev> <368631.rc1899767406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368631#discussion_r1899769849
X-GitHub-Login: damidoug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4911,6 +4911,12 @@
> [...]
>      githubId = 13533446;
>    };
> +  damidoug = {
> +    email = "contact@damidoug.dev";
> +    github = "damidoug";
> +    githubId = 75175586;
> +    name = "Douglas Damiano";
> +  };

I have an PR (#368618) to maintainer-list.nix but it was rejected, @drupol told me first to apply pr on pkgs.
