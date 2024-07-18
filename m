From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mricron: init at 1.0.20190902
Date: Thu, 18 Jul 2024 18:43:51 +0000
Message-ID: <301030.rc1683322566@nixpkgs.nixlore.dev>
In-Reply-To: <301030.patch.d0f0a642eb84@nixpkgs.nixlore.dev>
References: <301030@nixpkgs.nixlore.dev> <301030.patch.d0f0a642eb84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301030#discussion_r1683322566
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mr/mricron/package.nix b/pkgs/by-name/mr/mricron/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  meta = with lib; {
> +    description = pkgDescription;
> +    homepage = "http://people.cas.sc.edu/rorden/mricron/index.html";
> +    license = licenses.bsd1;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ adriangl ];
> +    mainProgram = "mricron";

```suggestion
  meta = {
    description = pkgDescription;
    homepage = "http://people.cas.sc.edu/rorden/mricron/index.html";
    license = lib.licenses.bsd1;
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [ adriangl ];
    mainProgram = "mricron";
```
