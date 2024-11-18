From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-pass-search-provider: init at 1.4.0
Date: Mon, 18 Nov 2024 17:01:29 +0000
Message-ID: <323291.rc1846951094@nixpkgs.nixlore.dev>
In-Reply-To: <323291.patch.5403a688978a@nixpkgs.nixlore.dev>
References: <323291@nixpkgs.nixlore.dev> <323291.patch.5403a688978a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323291#discussion_r1846951094
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-pass-search-provider/package.nix b/pkgs/by-name/gn/gnome-pass-search-provider/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    wrapPythonProgramsIn "$out/lib" "$out $propagatedBuildInputs"
> +  '';
> +
> +  meta = {
> +    description = "Pass password manager search provider for gnome-shell";
> +    homepage = "https://github.com/jle64/gnome-pass-search-provider";
> +    license = lib.licenses.gpl3;
> +    maintainers = with lib.maintainers; [ lelgenio ];

```suggestion
    maintainers = with lib.maintainers; [ lelgenio ];
    mainProgram = "gnome-pass-search-provider";
```
(if that is correct)
