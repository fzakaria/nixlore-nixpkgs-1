From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bibiman: init at 0.11.0
Date: Mon, 10 Mar 2025 12:28:23 +0000
Message-ID: <387542.rc1987188458@nixpkgs.nixlore.dev>
In-Reply-To: <387542.patch.1e5335565da2@nixpkgs.nixlore.dev>
References: <387542@nixpkgs.nixlore.dev> <387542.patch.1e5335565da2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387542#discussion_r1987188458
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bibiman/package.nix b/pkgs/by-name/bi/bibiman/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  doInstallCheck = true;
> +  versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";
> +  versionCheckProgramArg = [ "--version" ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A TUI for fast and simple interacting with your BibLaTeX database";

```suggestion
    description = "TUI for fast and simple interacting with your BibLaTeX database";
```
