From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portfolio_rs: init at 0.6.0
Date: Sat, 05 Jul 2025 14:39:50 +0000
Message-ID: <422709.rc2187337135@nixpkgs.nixlore.dev>
In-Reply-To: <422709.patch.8fcdda901ef7@nixpkgs.nixlore.dev>
References: <422709@nixpkgs.nixlore.dev> <422709.patch.8fcdda901ef7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422709#discussion_r2187337135
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portfolio_rs/package.nix b/pkgs/by-name/po/portfolio_rs/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A command line tool for managing financial investment portfolios.";
> +    homepage = "https://github.com/MarkusZoppelt/portfolio_rs";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.MarkusZoppelt ];
> +    platforms = platforms.all;

```suggestion
  meta = {
    description = "A command line tool for managing financial investment portfolios.";
    homepage = "https://github.com/MarkusZoppelt/portfolio_rs";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ MarkusZoppelt ];
```
