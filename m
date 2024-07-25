From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/README: Add function Inputs guidelines
Date: Thu, 25 Jul 2024 15:15:00 +0000
Message-ID: <329400.rc1691641390@nixpkgs.nixlore.dev>
In-Reply-To: <329400.patch.667f3a73f7ed@nixpkgs.nixlore.dev>
References: <329400@nixpkgs.nixlore.dev> <329400.patch.667f3a73f7ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329400#discussion_r1691641390
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -251,25 +251,42 @@ You, as the writer of documentation, are still in charge of its content.
> [...]
> +    : A brief explanation including when and when not to pass this attribute.
> +
> +    : _Default:_ the output path's hash.
>    ```
>  
> +  Checklist:
> +  - Start with a synopsis, to show the order of positional arguments.
> +  - Metavariables are in emphasized code spans: ``` *`arg1`* ```. Metavariables are placeholders where users may write arbitrary expressions. This includes positional arguments.

```suggestion
  - Metavariables are in emphasized code spans: ``` `arg1` ```. Metavariables are placeholders where users may write arbitrary expressions. This includes positional arguments.
```
