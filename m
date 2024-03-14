From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iotas: 0.2.7 -> 0.2.10
Date: Thu, 14 Mar 2024 18:22:07 +0000
Message-ID: <295645.rc1525323300@nixpkgs.nixlore.dev>
In-Reply-To: <295645.patch.8988bbd387c9@nixpkgs.nixlore.dev>
References: <295645@nixpkgs.nixlore.dev> <295645.patch.8988bbd387c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295645#discussion_r1525323300
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/iotas/default.nix b/pkgs/applications/office/iotas/default.nix
> @@ -69,7 +70,8 @@ python3.pkgs.buildPythonApplication rec {
>      description = "Simple note taking with mobile-first design and Nextcloud sync";
>      homepage = "https://gitlab.gnome.org/cheywood/iotas";
>      license = licenses.gpl3Plus;
> -    platforms = platforms.linux;
> +    platforms = platforms.unix;

```suggestion
```

WebKitGTK doesn't support Darwin, though.
