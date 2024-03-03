From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsmangler: init at 1.5-unstable-2019-07-24
Date: Sun, 03 Mar 2024 11:32:09 +0000
Message-ID: <290233.rc1510244515@nixpkgs.nixlore.dev>
In-Reply-To: <290233.patch.96bc182a2203@nixpkgs.nixlore.dev>
References: <290233@nixpkgs.nixlore.dev> <290233.patch.96bc182a2203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290233#discussion_r1510244515
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rsmangler/package.nix b/pkgs/by-name/rs/rsmangler/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Perform various manipulations on the wordlists";
> +    homepage = "https://github.com/digininja/RSMangler";
> +    license = licenses.cc-by-sa-20;
> +    mainProgram = "rsmangler";
> +    maintainers = with maintainers; [ d3vil0p3r ];
> +    platforms = platforms.unix;

```suggestion
    platforms = ruby.meta.platforms;
```
