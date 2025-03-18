From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: improve README.md
Date: Tue, 18 Mar 2025 14:12:52 +0000
Message-ID: <390953.rc2001155667@nixpkgs.nixlore.dev>
In-Reply-To: <390953.rc2000988329@nixpkgs.nixlore.dev>
References: <390953@nixpkgs.nixlore.dev> <390953.rc2000988329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390953#discussion_r2001155667
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/README.md b/pkgs/by-name/ni/nixos-rebuild-ng/README.md
> @@ -73,22 +73,22 @@ all tools that expect it in that location should work.
> [...]
>  ```
>  
>  The command above will build, run the unit tests and linters, and also check if
>  the code is formatted. However, sometimes is more convenient to run just a few
>  tests to debug, in this case you can run:
>  
> -```console
> +```sh

It is stated in the answer that it's for "a shell session command sequence as it looks to the user (with prompts, not just as contents of a hypothetical script file)."

Here it is just a shell command. Plus, the linked answer doesn't consider the treesitter use case.
