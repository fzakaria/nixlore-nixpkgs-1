From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Fri, 02 Aug 2024 20:14:16 +0000
Message-ID: <318614.rc1702280114@nixpkgs.nixlore.dev>
In-Reply-To: <318614.rc1701745412@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev> <318614.rc1701745412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#discussion_r1702280114
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -334,36 +334,57 @@ appendToVar() {
> [...]
>  
> +# Concatenate a list of strings ($2) with a separator ($1) between each element.
> +# The list can be an indexed array of strings or a single string. A single string
> +# is split on spaces and then concatenated with the separator.
> +#
> +# $ flags="a b c"
> +# $ concatStringsSep ";" flags
> +# a;b;c

Did that!
