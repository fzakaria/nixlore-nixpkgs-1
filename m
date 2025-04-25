From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: --add-flag and --append-flag arguments
Date: Fri, 25 Apr 2025 19:56:49 +0000
Message-ID: <400649.rc2060811915@nixpkgs.nixlore.dev>
In-Reply-To: <400649.patch.7b9c6346ffc9@nixpkgs.nixlore.dev>
References: <400649@nixpkgs.nixlore.dev> <400649.patch.7b9c6346ffc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400649#discussion_r2060811915
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -22,10 +22,12 @@ assertExecutable() {
> [...]
> -# --add-flags    ARGS    : prepend ARGS to the invocation of the executable
> +# --add-flag     ARG     : prepend the single argument ARG to the invocation of the executable
>  #                          (that is, *before* any arguments passed on the command line)
> -# --append-flags ARGS    : append ARGS to the invocation of the executable
> +# --append-flag  ARG     : append the single argument ARG to the invocation of the executable
>  #                          (that is, *after* any arguments passed on the command line)
> +# --add-flags    ARGS    : prepend ARGS verbatim to the Bash-interpreted invocation of the executable
> +# --append-flags ARGS    : prepend ARGS verbatim to the Bash-interpreted invocation of the executable

```suggestion
# --append-flags ARGS    : append ARGS verbatim to the Bash-interpreted invocation of the executable
```
