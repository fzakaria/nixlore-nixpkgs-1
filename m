From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] shantell-sans: init at 1.011
Date: Wed, 13 Nov 2024 09:01:27 +0000
Message-ID: <355623.rc1839783398@nixpkgs.nixlore.dev>
In-Reply-To: <355623.patch.01202b0aab15@nixpkgs.nixlore.dev>
References: <355623@nixpkgs.nixlore.dev> <355623.patch.01202b0aab15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355623#discussion_r1839783398
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/shantell-sans/default.nix b/pkgs/data/fonts/shantell-sans/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://shantellsans.com/";
> +    description = "A marker-style font built for creative expression, typographic play, and animation.";
> +    license = licenses.ofl;
> +    maintainers = [ maintainers.bodby ];
> +    platforms = platforms.all;

```suggestion
  meta = {
    homepage = "https://shantellsans.com/";
    description = "A marker-style font built for creative expression, typographic play, and animation.";
    license = lib.licenses.ofl;
    maintainers = with lib.maintainers; [ bodby ];
    platforms = lib.platforms.all;
```
