From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: improve README.md
Date: Tue, 18 Mar 2025 14:38:18 +0000
Message-ID: <390953.rc2001211986@nixpkgs.nixlore.dev>
In-Reply-To: <390953.rc2000988329@nixpkgs.nixlore.dev>
References: <390953@nixpkgs.nixlore.dev> <390953.rc2000988329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390953#discussion_r2001211986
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

Then why didn't you mention the 1st instance of this?

https://github.com/NixOS/nixpkgs/blob/cc6e668ab375f93580535d2fd2b70a9dcef52742/pkgs/by-name/ni/nixos-rebuild-ng/README.md?plain=1#L74-L78

Because if the first one is somehow not a "shell session", then I'm even more confused.
