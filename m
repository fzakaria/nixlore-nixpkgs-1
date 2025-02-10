From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolmen_lsp: init at 0.10
Date: Mon, 10 Feb 2025 07:35:31 +0000
Message-ID: <380805.rc1948521931@nixpkgs.nixlore.dev>
In-Reply-To: <380805.patch.e4a61bdfc88e@nixpkgs.nixlore.dev>
References: <380805@nixpkgs.nixlore.dev> <380805.patch.e4a61bdfc88e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380805#discussion_r1948521931
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/dolmen/lsp.nix b/pkgs/development/ocaml-modules/dolmen/lsp.nix
> @@ -0,0 +1,34 @@
> [...]
> +  buildDunePackage,
> +  dolmen,
> +  dolmen_loop,
> +  dolmen_type,
> +  linol,
> +  linol-lwt,
> +  logs,
> +# lsp, # transitive dependency from linol

What’s the purpose of this comment?
