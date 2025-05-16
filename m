From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dumpvdl2: init at 2.4.0
Date: Fri, 16 May 2025 03:59:25 +0000
Message-ID: <402481.rc2092278976@nixpkgs.nixlore.dev>
In-Reply-To: <402481.rc2090982433@nixpkgs.nixlore.dev>
References: <402481@nixpkgs.nixlore.dev> <402481.rc2090982433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402481#discussion_r2092278976
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dumpvdl2/package.nix b/pkgs/by-name/du/dumpvdl2/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    homepage = "https://github.com/szpajder/dumpvdl2";
> +    description = "VDL Mode 2 message decoder and protocol analyzer";
> +    license = lib.licenses.gpl3Plus;
> +    platforms = with lib.platforms; linux ++ darwin;
> +    maintainers = [ lib.maintainers.mafo ];

```suggestion
    maintainers = [ lib.maintainers.mafo ];
    mainProgram = "dumpvdl2";
```
