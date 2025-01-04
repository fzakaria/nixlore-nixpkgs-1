From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmodman: init at 0.2.3
Date: Sat, 04 Jan 2025 16:46:11 +0000
Message-ID: <266887.rc1903124370@nixpkgs.nixlore.dev>
In-Reply-To: <266887.patch.dafdde4ccdf7@nixpkgs.nixlore.dev>
References: <266887@nixpkgs.nixlore.dev> <266887.patch.dafdde4ccdf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266887#discussion_r1903124370
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmodman/package.nix b/pkgs/by-name/dm/dmodman/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "TUI downloader and update checker for Nexusmods.com";
> +    homepage = "https://github.com/dandels/dmodman";
> +    license = licenses.mit;
> +    mainProgram = "dmodman";
> +    maintainers = [ maintainers.schnusch ];
> +  };

```suggestion
  meta = {
    description = "TUI downloader and update checker for Nexusmods.com";
    homepage = "https://github.com/dandels/dmodman";
    license = lib.licenses.mit;
    mainProgram = "dmodman";
    maintainers = [ lib.maintainers.schnusch ];
  };
```
