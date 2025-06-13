From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netcap: init at 0.6.11
Date: Fri, 13 Jun 2025 15:19:37 +0000
Message-ID: <414553.rc2145321572@nixpkgs.nixlore.dev>
In-Reply-To: <414553.patch.aa60bfcd1678@nixpkgs.nixlore.dev>
References: <414553@nixpkgs.nixlore.dev> <414553.patch.aa60bfcd1678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414553#discussion_r2145321572
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wandio/package.nix b/pkgs/by-name/wa/wandio/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=^([0-9.-]+)$" ]; };
> +
> +  meta = {
> +    description = "C library for simple and efficient file IO";
> +    homepage = "https://github.com/LibtraceTeam/wandio";
> +    changelog = "https://github.com/LibtraceTeam/wandio/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.gpl2Plus;

```suggestion
    license = lib.licenses.lgpl3Only;
```

https://github.com/LibtraceTeam/wandio/blob/4.2.6-1/README#L34-L36
