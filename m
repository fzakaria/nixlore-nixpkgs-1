From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update conventions with repl examples and function (in|out)puts
Date: Sat, 13 Jan 2024 19:01:36 +0000
Message-ID: <280520.rc1451589425@nixpkgs.nixlore.dev>
In-Reply-To: <280520.rc1451027164@nixpkgs.nixlore.dev>
References: <280520@nixpkgs.nixlore.dev> <280520.rc1451027164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280520#discussion_r1451589425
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

I updated the PR with another clarification to avoid this kind of misunderstanding again.
