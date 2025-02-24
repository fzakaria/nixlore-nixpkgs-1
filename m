From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] py7zr: init at 0.22.0; pyppmd: init at 1.1.1; pybcj: init at 1.0.3; multivolumefile: init at 0.2.3; inflate64: init at 1.0.1
Date: Mon, 24 Feb 2025 09:18:09 +0000
Message-ID: <384329.rc1967258835@nixpkgs.nixlore.dev>
In-Reply-To: <384329.rc1967182459@nixpkgs.nixlore.dev>
References: <384329@nixpkgs.nixlore.dev> <384329.rc1967182459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384329#discussion_r1967258835
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/multivolumefile/default.nix b/pkgs/development/python-modules/multivolumefile/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "multivolumefile"
> +  ];
> +
> +  meta = {
> +    homepage = "https://codeberg.org/miurahr/multivolume";
> +    description = "Library to provide a file-object wrapping multiple files as virtually like as a single file";

Done. For `py7zr` I had to use `builtins.replaceStrings` for the changelog link to jump to the correct place on the page; not sure whether there's a more elegant way to do this.
