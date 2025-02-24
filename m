From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ficsit-cli: init at 0.6.0, maintainers: add weirdrock
Date: Mon, 24 Feb 2025 08:54:25 +0000
Message-ID: <368980.rc1967226328@nixpkgs.nixlore.dev>
In-Reply-To: <368980.patch.dcf45820e972@nixpkgs.nixlore.dev>
References: <368980@nixpkgs.nixlore.dev> <368980.patch.dcf45820e972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368980#discussion_r1967226328
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/ficsit-cli/package.nix b/pkgs/by-name/fi/ficsit-cli/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  meta = {
> +    description = "CLI tool for managing Satisfactory mods";
> +    homepage = "https://github.com/satisfactorymodding/ficsit-cli";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [
> +      weirdrock
> +      vilsol
> +    ];

```suggestion
    ];
    mainProgram = "ficsit-cli";
```
