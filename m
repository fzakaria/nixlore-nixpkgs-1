From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/qt: refresh
Date: Sun, 11 Feb 2024 23:18:32 +0000
Message-ID: <287169.rc1485686322@nixpkgs.nixlore.dev>
In-Reply-To: <287169.patch.76081bed3a06@nixpkgs.nixlore.dev>
References: <287169@nixpkgs.nixlore.dev> <287169.patch.76081bed3a06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287169#discussion_r1485686322
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/qt.section.md b/doc/languages-frameworks/qt.section.md
> @@ -3,72 +3,61 @@
> [...]
> -  zeal-qt6 = qt6Packages.callPackage ../data/documentation/zeal { };
> -  zeal = zeal-qt5;
> -```
> +This may become default in the future, see [NixOS/nixpkgs#269674](https://github.com/NixOS/nixpkgs/pull/269674).
> +:::
>  
> -## Locating runtime dependencies {#qt-runtime-dependencies}
> +## Packages supporting multiple Qt versions {#qt-versions}

The header ids are here so that documentation links don't become invalid. We can manually add anchors for previous ids:

```suggestion
[]{#qt-runtime-dependencies}
## Packages supporting multiple Qt versions {#qt-versions}
```
