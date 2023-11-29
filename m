From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resources: init at 1.2.1
Date: Wed, 29 Nov 2023 22:59:36 +0000
Message-ID: <270250.rc1409968610@nixpkgs.nixlore.dev>
In-Reply-To: <270250.patch.ed03ef9581ae@nixpkgs.nixlore.dev>
References: <270250@nixpkgs.nixlore.dev> <270250.patch.ed03ef9581ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270250#discussion_r1409968610
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resources/package.nix b/pkgs/by-name/re/resources/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  buildInputs = [
> +    glib
> +    gtk4
> +    libadwaita
> +  ];
> +
> +  mesonFlags = [
> +    "-Dprofile=default"

```suggestion
    (lib.mesonOption "profile" "default")
```
