From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpegli: init at 0-unstable-2025-02-11
Date: Mon, 02 Jun 2025 12:04:03 +0000
Message-ID: <413118.rc2120945572@nixpkgs.nixlore.dev>
In-Reply-To: <413118.patch.73512d9238eb@nixpkgs.nixlore.dev>
References: <413118@nixpkgs.nixlore.dev> <413118.patch.73512d9238eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413118#discussion_r2120945572
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jp/jpegli/package.nix b/pkgs/by-name/jp/jpegli/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  doCheck = true;
> +
> +  passthru = {
> +    updateScript = unstableGitUpdater { };
> +  };
> +
> +  meta = {
> +    description = "An improved JPEG encoder and decoder implementation";

```suggestion
    description = "Improved JPEG encoder and decoder implementation";
```
