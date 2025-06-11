From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trelby: init at 2.4.15
Date: Wed, 11 Jun 2025 13:12:41 +0000
Message-ID: <411523.rc2140100199@nixpkgs.nixlore.dev>
In-Reply-To: <411523.patch.cea7fa48963c@nixpkgs.nixlore.dev>
References: <411523@nixpkgs.nixlore.dev> <411523.patch.cea7fa48963c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411523#discussion_r2140100199
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trelby/package.nix b/pkgs/by-name/tr/trelby/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    reportlab
> +    gtk3
> +    glib
> +    gsettings-desktop-schemas
> +  ];
> +
> +  meta = {
> +    description = "Free, multiplatform, feature-rich screenwriting program!";

```suggestion
    description = "Free, multiplatform, feature-rich screenwriting program";
```
Sorry, missed this one at the previous review.
