From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruri: init at 3.8
Date: Sat, 12 Apr 2025 11:14:08 +0000
Message-ID: <398079.rc2040635022@nixpkgs.nixlore.dev>
In-Reply-To: <398079.patch.8d568e70ed6e@nixpkgs.nixlore.dev>
References: <398079@nixpkgs.nixlore.dev> <398079.patch.8d568e70ed6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398079#discussion_r2040635022
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/ruri/package.nix b/pkgs/by-name/ru/ruri/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "A self-contained Linux container implementation";
> +    homepage = "https://wiki.crack.moe/ruri";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;
> +    maintainers = [ dabao1955 ];

```suggestion
    maintainers = [ lib.maintainers.dabao1955 ];
```
