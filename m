From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] satty: init at 0.7.0
Date: Wed, 22 Nov 2023 17:51:20 +0000
Message-ID: <268980.rc1402478411@nixpkgs.nixlore.dev>
In-Reply-To: <268980.patch.aa92c1f31747@nixpkgs.nixlore.dev>
References: <268980@nixpkgs.nixlore.dev> <268980.patch.aa92c1f31747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268980#discussion_r1402478411
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satty/package.nix b/pkgs/by-name/sa/satty/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    glib
> +    gtk4
> +    libadwaita
> +    pango
> +  ];
> +
> +  meta = with lib; {
> +    description = "Satty - A Screenshot Annotation Tool inspired by Swappy and Flameshot";

```suggestion
    description = "A screenshot annotation tool inspired by Swappy and Flameshot";
```
See: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
