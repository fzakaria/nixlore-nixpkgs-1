From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiny-dfr: init at 0.2.0
Date: Wed, 17 Apr 2024 17:42:53 +0000
Message-ID: <277549.rc1569228300@nixpkgs.nixlore.dev>
In-Reply-To: <277549.patch.6fbb21cef49d@nixpkgs.nixlore.dev>
References: <277549@nixpkgs.nixlore.dev> <277549.patch.6fbb21cef49d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277549#discussion_r1569228300
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tiny-dfr/package.nix b/pkgs/by-name/ti/tiny-dfr/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-QOkztErJLFXPxCb8MvaXi7jGXeI5A0q8LwZtYddzUZE=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ cairo gdk-pixbuf glib libinput libxml2 pango udev ];
> +
> +  postConfigure = ''

```suggestion
  postPatch = ''
```
