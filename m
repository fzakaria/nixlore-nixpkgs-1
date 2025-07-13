From: "langsjo" <langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ia-writer-mono: init at 0-unstable-2023-06-16
Date: Sun, 13 Jul 2025 16:54:56 +0000
Message-ID: <424810.rc2203464769@nixpkgs.nixlore.dev>
In-Reply-To: <424810.patch.e1d28ae48680@nixpkgs.nixlore.dev>
References: <424810@nixpkgs.nixlore.dev> <424810.patch.e1d28ae48680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424810#discussion_r2203464769
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ia/ia-writer-mono/package.nix b/pkgs/by-name/ia/ia-writer-mono/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "iA Writer Mono Typeface";
> +    homepage = "https://ia.net/topics/in-search-of-the-perfect-writing-font";
> +    license = licenses.ofl;
> +    platforms = platforms.all;
> +    maintainers = [ ];
> +  };

```suggestion
  meta = {
    description = "iA Writer Mono Typeface";
    homepage = "https://ia.net/topics/in-search-of-the-perfect-writing-font";
    license = lib.licenses.ofl;
    platforms = lib.platforms.all;
    maintainers = [ ];
  };
```
https://github.com/NixOS/nixpkgs/issues/208242
