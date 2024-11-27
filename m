From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs-redirects: init
Date: Wed, 27 Nov 2024 14:23:20 +0000
Message-ID: <357383.rc1860757817@nixpkgs.nixlore.dev>
In-Reply-To: <357383.patch.ae8024214522@nixpkgs.nixlore.dev>
References: <357383@nixpkgs.nixlore.dev> <357383.patch.ae8024214522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357383#discussion_r1860757817
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-render-docs-redirects/src/nixos_render_docs_redirects/__init__.py b/pkgs/by-name/ni/nixos-render-docs-redirects/src/nixos_render_docs_redirects/__init__.py
> @@ -0,0 +1,130 @@
> [...]
> +
> +    rename_id_cmd = commands.add_parser("rename-identifier")
> +    rename_id_cmd.add_argument("old_identifier", type=str)
> +    rename_id_cmd.add_argument("new_identifier", type=str)
> +
> +    remove_redirect_cmd = commands.add_parser("remove-and-redirect")
> +    remove_redirect_cmd.add_argument("identifier", type=str)
> +    remove_redirect_cmd.add_argument("target_identifer", type=str)

```suggestion
    remove_redirect_cmd.add_argument("target_identifier", type=str)
```
