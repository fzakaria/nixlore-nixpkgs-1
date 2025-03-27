From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretls: init at 3.8.1
Date: Thu, 27 Mar 2025 19:03:35 +0000
Message-ID: <393761.rc2017456969@nixpkgs.nixlore.dev>
In-Reply-To: <393761.patch.1e71d05f752c@nixpkgs.nixlore.dev>
References: <393761@nixpkgs.nixlore.dev> <393761.patch.1e71d05f752c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393761#discussion_r2017456969
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libretls/package.nix b/pkgs/by-name/li/libretls/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  # https://git.causal.agency/libretls/about/
> +  updateAutotoolsGnuConfigScriptsPhase = ''
> +    autoreconf -fi
> +  '';
> +
> +  meta = {
> +    description = "libtls for OpenSSL";
> +    homepage = "https://git.causal.agency/libretls/about/";

```suggestion
    homepage = "https://git.causal.agency/libretls/about/";
    changelog = "https://git.causal.agency/libretls/tag/?h=${finalAttrs.version}";
```
