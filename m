From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: --add-flag and --append-flag arguments
Date: Fri, 25 Apr 2025 10:24:03 +0000
Message-ID: <400649.rc2059979106@nixpkgs.nixlore.dev>
In-Reply-To: <400649.patch.7b9c6346ffc9@nixpkgs.nixlore.dev>
References: <400649@nixpkgs.nixlore.dev> <400649.patch.7b9c6346ffc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400649#discussion_r2059979106
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -22,10 +22,12 @@ assertExecutable() {
>  # --unset        VAR     : remove VAR from the environment
>  # --chdir        DIR     : change working directory (use instead of --run "cd DIR")
>  # --run          COMMAND : run command before the executable
> -# --add-flags    ARGS    : prepend ARGS to the invocation of the executable
> +# --add-flag    ARG      : prepend the single argument ARG to the invocation of the executable

```suggestion
# --add-flag     ARG     : prepend the single argument ARG to the invocation of the executable
```
