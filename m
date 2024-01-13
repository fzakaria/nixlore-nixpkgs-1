From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update conventions with repl examples and function (in|out)puts
Date: Sat, 13 Jan 2024 19:00:51 +0000
Message-ID: <280520.rc1451589337@nixpkgs.nixlore.dev>
In-Reply-To: <280520.rc1451027164@nixpkgs.nixlore.dev>
References: <280520@nixpkgs.nixlore.dev> <280520.rc1451027164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280520#discussion_r1451589337
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -184,12 +184,64 @@ In that case, please open an issue about the particular documentation convention
> [...]
> +- Use [definition lists](#definition-lists) to document function arguments, the attributes of such arguments, or any other attribute sets in general. For example:
>  
>    ```markdown
>    # pkgs.coolFunction
> 
>    Description of what `coolFunction` does.
> +
> +  ## Inputs

"ditching" is a strong word - there hasn't been any convention before this, so there's nothing to "ditch".
In any case, I think this comment misunderstands what the convention is about. This is something to provide a common structure to make it easier for people to navigate any part of the manual. It doesn't say how to write the content of each heading.

There is another convention to use definition lists for arguments and attributes, which is also there to provide a common structure for readers. Applied to your example, the `name`, `drvAttr`, and `buildCommand` inputs should ideally be structured in a definition list. That still doesn't force anyone to "ditch" the style notation you like.
