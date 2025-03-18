From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/module-system: Introduce concepts
Date: Tue, 18 Mar 2025 22:18:22 +0000
Message-ID: <390993.rc2002106106@nixpkgs.nixlore.dev>
In-Reply-To: <390993.patch.e9d3fc987add@nixpkgs.nixlore.dev>
References: <390993@nixpkgs.nixlore.dev> <390993.patch.e9d3fc987add@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390993#discussion_r2002106106
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/module-system/module-system.chapter.md b/doc/module-system/module-system.chapter.md
> @@ -1,13 +1,211 @@
> [...]
> -This chapter is new and not complete yet.
> +Its purpose is to "extend" the Nix language with
> +
> +- **dynamic type checking** to find mistakes early on, improving error messages;
> +- **documentation**, so that each option has a description, conveniently located in the file that declares it
> +- **modularity** or **aspect oriented programming**: separate files can all contribute to the same option.
> +
> +The following sections are dense introductory reference material.

```suggestion
The following sections are introductory reference material.
```

Not sure what "dense" would mean.
