From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gaphor: 2.8.2 -> 2.23.2
Date: Thu, 22 Feb 2024 19:46:02 +0000
Message-ID: <283526.rc1499851435@nixpkgs.nixlore.dev>
In-Reply-To: <283526.patch.973f8ea0975c@nixpkgs.nixlore.dev>
References: <283526@nixpkgs.nixlore.dev> <283526.patch.973f8ea0975c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283526#discussion_r1499851435
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gaphor/default.nix b/pkgs/tools/misc/gaphor/default.nix
> @@ -1,52 +1,77 @@
> [...]
>    buildInputs = [
> -    gtksourceview4
> +    # Adds Gtk4 namespace
> +    gtksourceview5
> +    # Adds Adw namespace
> +    libadwaita
> +    # Adds Pango namespace
>      pango

```suggestion
    gtksourceview5 # Adds Gtk4 gobject namespace
    libadwaita # Adds Adw gobject namespace
    pango # Adds Pango gobject namespace
```
we can write that a bit compacter and we should mention what namespace
