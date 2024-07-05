From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.gitlab: init at 0.1.8
Date: Fri, 05 Jul 2024 19:23:13 +0000
Message-ID: <324790.rc1667078495@nixpkgs.nixlore.dev>
In-Reply-To: <324790.patch.c1ee3e7ed5ea@nixpkgs.nixlore.dev>
References: <324790@nixpkgs.nixlore.dev> <324790.patch.c1ee3e7ed5ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324790#discussion_r1667078495
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/gitlab/unix.nix b/pkgs/development/ocaml-modules/gitlab/unix.nix
> @@ -0,0 +1,34 @@
> [...]
> +    gitlab
> +    cmdliner
> +    cohttp
> +    cohttp-lwt-unix
> +    tls
> +    lwt
> +    stringext
> +  ];

`requires = "cmdliner cohttp-lwt-unix gitlab lwt.unix"`

Rest should go into `buildInputs`
