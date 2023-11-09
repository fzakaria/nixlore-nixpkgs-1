From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: avoid 'simply'
Date: Thu, 09 Nov 2023 12:07:57 +0000
Message-ID: <266434.rc1387911728@nixpkgs.nixlore.dev>
In-Reply-To: <266434.rc1387727675@nixpkgs.nixlore.dev>
References: <266434@nixpkgs.nixlore.dev> <266434.rc1387727675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266434#discussion_r1387911728
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-documentation.chapter.md b/nixos/doc/manual/development/writing-documentation.chapter.md
> @@ -50,7 +50,7 @@ pandoc -f markdown_github -t docbook5 docs.md -o my-section.md
>  Pandoc can also quickly convert a single `section.xml` to HTML, which is
>  helpful when drafting.
>  
> -Sometimes writing valid DocBook is simply too difficult. In this case,
> +Sometimes writing valid DocBook is too difficult. In this case,

No, I just mean, for something like "a monad is simply a particular monoid in the category of endomorphisms" I see the value in removing simply or rewording, but for most of these I wouldn't have bothered.
