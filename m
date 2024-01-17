From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: add types to template
Date: Wed, 17 Jan 2024 08:23:11 +0000
Message-ID: <281220.rc1454920419@nixpkgs.nixlore.dev>
In-Reply-To: <281220.patch.d6a12ff1f1fd@nixpkgs.nixlore.dev>
References: <281220@nixpkgs.nixlore.dev> <281220.patch.d6a12ff1f1fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281220#discussion_r1454920419
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -188,24 +188,24 @@ In that case, please open an issue about the particular documentation convention
> [...]
>  
> -  `name`
> +  `name` (String)
>  
>    : The name of the resulting image.
>  
> -  `tag` _optional_
> +  `tag` (String, _optional_)

```suggestion
  `tag` (String; _optional_)
```

When there's more than one type allowed, sometimes I have to use a comma to separate them, so I started using a semicolon to separate the types from additional properties. Example: `Path, List of Paths, or Null; _optional_`.

Also open to suggestions on a different approach.
