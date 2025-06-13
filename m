From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] njq: init at 0.0.3.1
Date: Fri, 13 Jun 2025 02:42:50 +0000
Message-ID: <412433.rc2144100725@nixpkgs.nixlore.dev>
In-Reply-To: <412433.patch.9d25b64d0487@nixpkgs.nixlore.dev>
References: <412433@nixpkgs.nixlore.dev> <412433.patch.9d25b64d0487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412433#discussion_r2144100725
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nj/njq/package.nix b/pkgs/by-name/nj/njq/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  meta = {
> +    description = "Command-line JSON processor using nix as query language";
> +    homepage = "https://github.com/Rucadi/njq";
> +    mainProgram = "njq";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ powwu ];
> +    platforms = lib.platforms.all;

```suggestion
```
`buildRustPackage` sets available platforms.
