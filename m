From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plakativ: init at 0.5.3
Date: Sat, 04 Jan 2025 17:38:02 +0000
Message-ID: <370914.rc1903130520@nixpkgs.nixlore.dev>
In-Reply-To: <370914.patch.2d53678b816c@nixpkgs.nixlore.dev>
References: <370914@nixpkgs.nixlore.dev> <370914.patch.2d53678b816c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370914#discussion_r1903130520
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plakativ/package.nix b/pkgs/by-name/pl/plakativ/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    ]
> +    ++ lib.optional guiSupport tkinter;
> +
> +  meta = {
> +    description = "Convert a PDF into a large poster that can be printed on multiple smaller pages";
> +    mainProgram = "plakativ";
> +    homepage = "https://gitlab.mister-muffin.de/josch/plakativ";
> +    license = lib.licenses.gpl3;

The file header doesn't mention "or any later version".

```suggestion
    license = lib.licenses.gpl3Only;
```
