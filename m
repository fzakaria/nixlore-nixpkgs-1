From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreddit: remove as unmaintained upstream
Date: Wed, 17 Jul 2024 14:56:52 +0000
Message-ID: <327939.rc1681209839@nixpkgs.nixlore.dev>
In-Reply-To: <327939.patch.f7a0c71b615d@nixpkgs.nixlore.dev>
References: <327939@nixpkgs.nixlore.dev> <327939.patch.f7a0c71b615d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327939#discussion_r1681209839
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -729,6 +729,7 @@ mapAliases ({
>    librdf = lrdf; # Added 2020-03-22
>    LibreArp = librearp; # Added 2024-06-12
>    LibreArp-lv2 = librearp-lv2; # Added 2024-06-12
> +  libreddit = throw "'libreddit' has been removed because it is unmaintained upstream. Consider using 'redlib', a maintained fork"; # Added 2023-09-07"

```suggestion
  libreddit = throw "'libreddit' has been removed because it is unmaintained upstream. Consider using 'redlib', a maintained fork"; # Added 2023-09-07
```
