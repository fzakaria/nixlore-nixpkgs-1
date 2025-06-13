From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netcap: init at 0.6.11
Date: Fri, 13 Jun 2025 15:26:46 +0000
Message-ID: <414553.rc2145337656@nixpkgs.nixlore.dev>
In-Reply-To: <414553.patch.b139e8d93333@nixpkgs.nixlore.dev>
References: <414553@nixpkgs.nixlore.dev> <414553.patch.b139e8d93333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414553#discussion_r2145337656
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtrace/package.nix b/pkgs/by-name/li/libtrace/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=^([0-9.-]+)$" ]; };
> +
> +  meta = {
> +    description = "C Library for working with network packet traces";
> +    homepage = "https://github.com/LibtraceTeam/libtrace";
> +    changelog = "https://github.com/LibtraceTeam/libtrace/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.gpl3Only;

```suggestion
    license = lib.licenses.lgpl3Only;
```

https://github.com/LibtraceTeam/libtrace/blob/4.0.28-1/README#L34-L36
