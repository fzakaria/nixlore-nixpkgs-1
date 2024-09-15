From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: update `Installing` section
Date: Sun, 15 Sep 2024 11:22:39 +0000
Message-ID: <341995.rc1760025086@nixpkgs.nixlore.dev>
In-Reply-To: <341995.patch.3e4a99091d0a@nixpkgs.nixlore.dev>
References: <341995@nixpkgs.nixlore.dev> <341995.patch.3e4a99091d0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341995#discussion_r1760025086
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -515,15 +523,14 @@ Use the following commands:
> [...]
> -    ```ShellSession
> -    $ useradd -c 'Eelco Dolstra' -m eelco
> -    $ passwd eelco
> -    ```
> +    Note that some graphical display managers like SDDM do not
> +    allow `root` login by default so you might
> +    need to switch to TTY. Head to [](#sec-user-management)
> +    for more info regarding declaring user accounts.

We have note blocks for "Note that...", those will stand out rather than get lost in what is already a wall of text.

```suggestion
    ::: {.note}
    Some graphical display managers such as SDDM do not allow `root` login by default, so you might need to switch to TTY.
    Refer to [](#sec-user-management) for details on declaring user accounts.
    :::
```
