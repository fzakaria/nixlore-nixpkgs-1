From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goto: init at 2.1.0-unstable-2020-11-15
Date: Fri, 02 May 2025 12:24:25 +0000
Message-ID: <403594.rc2071538874@nixpkgs.nixlore.dev>
In-Reply-To: <403594.patch.c4419e283bd7@nixpkgs.nixlore.dev>
References: <403594@nixpkgs.nixlore.dev> <403594.patch.c4419e283bd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403594#discussion_r2071538874
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goto/package.nix b/pkgs/by-name/go/goto/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Alias and navigate to directories with tab completion";
> +    homepage = "https://github.com/${owner}/goto";
> +    changelog = "https://github.com/${owner}/goto/blob/${rev}/CHANGELOG.md";

```suggestion
    homepage = "https://github.com/iridakos/goto";
    changelog = "https://github.com/iridakos/goto/blob/${src.tag}/CHANGELOG.md";
```
