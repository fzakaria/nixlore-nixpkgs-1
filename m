From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plymouth-proxzima-theme: init at 0-unstable-2023-01-30
Date: Sat, 01 Jun 2024 14:51:02 +0000
Message-ID: <315961.rc1623234362@nixpkgs.nixlore.dev>
In-Reply-To: <315961.patch.4b3d62dcc9c4@nixpkgs.nixlore.dev>
References: <315961@nixpkgs.nixlore.dev> <315961.patch.4b3d62dcc9c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315961#discussion_r1623234362
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plymouth-proxzima-theme/package.nix b/pkgs/by-name/pl/plymouth-proxzima-theme/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +      --replace-fail "/usr/" "$out/"
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = unstableGitUpdater { };
> +
> +  meta = {
> +    description = "A techno Plymouth theme with crazy animation.";

```suggestion
    description = "A techno Plymouth theme with crazy animation";
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
