From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/module-system: Introduce concepts
Date: Tue, 18 Mar 2025 22:16:37 +0000
Message-ID: <390993.rc2002104510@nixpkgs.nixlore.dev>
In-Reply-To: <390993.patch.e9d3fc987add@nixpkgs.nixlore.dev>
References: <390993@nixpkgs.nixlore.dev> <390993.patch.e9d3fc987add@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390993#discussion_r2002104510
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
> @@ -1,13 +1,211 @@
> [...]
> -Compared to plain Nix, it adds documentation, type checking and composition or extensibility.
> +It was historically known as the NixOS module system.
>  
> -::: {.note}
> -This chapter is new and not complete yet.
> +Its purpose is to "extend" the Nix language with
> +
> +- **dynamic type checking** to find mistakes early on, improving error messages;

```suggestion
- **dynamic type checking** to catch and locate mistakes early on;
```

It would be a bit tone deaf to speak about improving error messages from the position of official documentation.
