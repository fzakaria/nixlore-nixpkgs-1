From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] letterpress: init at 2.1
Date: Sat, 25 May 2024 06:56:57 +0000
Message-ID: <313689.rc1614397980@nixpkgs.nixlore.dev>
In-Reply-To: <313689.patch.1d6594959f2e@nixpkgs.nixlore.dev>
References: <313689@nixpkgs.nixlore.dev> <313689.patch.1d6594959f2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313689#discussion_r1614397980
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/letterpress/package.nix b/pkgs/by-name/le/letterpress/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    description = "Create beautiful ASCII art";
> +    longDescription = ''
> +      Letterpress converts your images into a picture made up of ASCII characters.
> +      You can save the output to a file, copy it, and even change its resolution!
> +      High-res output can still be viewed comfortably by lowering the zoom factor.
> +    '';
> +    homepage = "https://apps.gnome.org/Letterpress/";
> +    license = licenses.gpl3Plus;

Please add `mainProgram`.
