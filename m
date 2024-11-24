From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conda: 4.11.0 -> 24.9.2
Date: Sun, 24 Nov 2024 16:00:17 +0000
Message-ID: <356246.rc1855482107@nixpkgs.nixlore.dev>
In-Reply-To: <356246.patch.b8f5c0eaeeb1@nixpkgs.nixlore.dev>
References: <356246@nixpkgs.nixlore.dev> <356246.patch.b8f5c0eaeeb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356246#discussion_r1855482107
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conda/package.nix b/pkgs/by-name/co/conda/package.nix
> @@ -31,67 +43,81 @@
> [...]
> +    description = "Conda is a package manager for Python";
> +    mainProgram = "conda-shell";
> +    homepage = "https://conda.io/";
> +    platforms = lib.platforms.linux;
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [
> +      jluttine
> +      bhipple

```suggestion
```
I no longer use conda (just pure nix these days), but otherwise the diff LGTM.
