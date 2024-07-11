From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsshub: init at 0-unstable-2024-07-08
Date: Thu, 11 Jul 2024 07:25:44 +0000
Message-ID: <325798.rc1673537384@nixpkgs.nixlore.dev>
In-Reply-To: <325798.patch.4c07a740f431@nixpkgs.nixlore.dev>
References: <325798@nixpkgs.nixlore.dev> <325798.patch.4c07a740f431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325798#discussion_r1673537384
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rsshub/package.nix b/pkgs/by-name/rs/rsshub/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "RSS feed generator";
> +    longDescription = ''
> +      RSSHub is an open source, easy to use, and extensible RSS feed generator. It's capable of generating RSS feeds from pretty much everything.
> +
> +      RSSHub delivers millions of contents aggregated from all kinds of sources, our vibrant open source community is ensuring the deliver of RSSHub's new routes, new features and bug fixes.

```suggestion
      RSSHub delivers millions of contents aggregated from all kinds of sources,
      our vibrant open source community is ensuring the deliver of RSSHub's new routes,
      new features and bug fixes.
```
