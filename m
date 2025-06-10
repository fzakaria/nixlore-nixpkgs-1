From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: point manual contributing guides to devmode's README
Date: Tue, 10 Jun 2025 16:04:36 +0000
Message-ID: <411326.rc2138288418@nixpkgs.nixlore.dev>
In-Reply-To: <411326.patch.46466bbab8fe@nixpkgs.nixlore.dev>
References: <411326@nixpkgs.nixlore.dev> <411326.patch.46466bbab8fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411326#discussion_r2138288418
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -56,11 +56,7 @@ Make sure that your local files aren't added to Git history by adding the follow
> [...]
>  #### `devmode`
>  
> -The shell in the manual source directory makes available a command, `devmode`.
> -It is a daemon, that:
> -1. watches the manual's source for changes and when they occur — rebuilds
> -2. HTTP serves the manual, injecting a script that triggers reload on changes
> -3. opens the manual in the default browser
> +Use [`devmode`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/de/devmode/README.md) for a live preview when editing the manual.

```suggestion
Use [`devmode`](../pkgs/by-name/de/devmode/README.md) for a live preview when editing the manual.
```
