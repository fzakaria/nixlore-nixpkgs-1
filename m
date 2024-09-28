From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/89] srcOnly: some readability improvements
Date: Sat, 28 Sep 2024 19:42:14 +0000
Message-ID: <344699.rc1779743592@nixpkgs.nixlore.dev>
In-Reply-To: <344699.patch.b49e3778afd7@nixpkgs.nixlore.dev>
References: <344699@nixpkgs.nixlore.dev> <344699.patch.b49e3778afd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344699#discussion_r1779743592
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/src-only/default.nix b/pkgs/build-support/src-only/default.nix
> @@ -1,22 +1,37 @@
> [...]
> +
>  # srcOnly is a utility builder that only fetches and unpacks the given `src`,
>  # and optionally patching with `patches` or adding build inputs.
>  #
>  # It can be invoked directly, or be used to wrap an existing derivation. Eg:
>  #
>  # > srcOnly pkgs.hello
>  #

While you're in the area, Gavin (@Pandapip1), do you might re-formatting this so that it shows up on Noogle?

https://github.com/NixOS/nixpkgs/pull/332466/files is a great example of how to do it.

CC @hsjobeki
