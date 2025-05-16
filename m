From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequential: init at 2.6.0
Date: Fri, 16 May 2025 09:19:56 +0000
Message-ID: <405429.rc2092681555@nixpkgs.nixlore.dev>
In-Reply-To: <405429.patch.6983559ede0d@nixpkgs.nixlore.dev>
References: <405429@nixpkgs.nixlore.dev> <405429.patch.6983559ede0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405429#discussion_r2092681555
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sequential/package.nix b/pkgs/by-name/se/sequential/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    mkdir -p $out/Applications/Sequential.app
> +    cp -R Sequential.app $out/Applications
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "A macOS native comic reader and image viewer";

```suggestion
    description = "macOS native comic reader and image viewer";
```
