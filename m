From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] numbat: init at 1.6.3
Date: Mon, 30 Oct 2023 09:49:32 +0000
Message-ID: <264241.rc1375937974@nixpkgs.nixlore.dev>
In-Reply-To: <264241.patch.53da5fe99640@nixpkgs.nixlore.dev>
References: <264241@nixpkgs.nixlore.dev> <264241.patch.53da5fe99640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264241#discussion_r1375937974
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/numbat/package.nix b/pkgs/by-name/nu/numbat/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  meta = with lib; {
> +    description = "High precision scientific calculator with full support for physical units";
> +    longDescription = ''
> +      A statically typed programming language for scientific computations
> +      with first class support for physical dimensions and units
> +    '';
> +    homepage = "https://numbat.dev";
> +    changelog = "https://https://github.com/sharkdp/numbat/releases/tag/v${version}";

:)

```suggestion
    changelog = "https://github.com/sharkdp/numbat/releases/tag/v${version}";
```
