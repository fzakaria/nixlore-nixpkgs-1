From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ophcrack-gui: init at 3.8.0
Date: Tue, 09 Apr 2024 08:02:34 +0000
Message-ID: <290496.rc1557161767@nixpkgs.nixlore.dev>
In-Reply-To: <290496.patch.433ed98f0dbc@nixpkgs.nixlore.dev>
References: <290496@nixpkgs.nixlore.dev> <290496.patch.433ed98f0dbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290496#discussion_r1557161767
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/ophcrack/package.nix b/pkgs/by-name/op/ophcrack/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +      hash = "sha256-sOKXOBpAYGLacU6IxjRzy3HCnGm4DFowDL2qP+DzG8M=";
> +    })
> +  ];
> +
> +  dontWrapQtApps = true;
> +
> +  configureFlags = [
> +    "--with-libssl=yes --enable-gui --enable-debug"

```suggestion
    "--with-libssl=yes"
    "--enable-gui"
    "--enable-debug"
```
