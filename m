From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.CoreSymbolication: refactor, unstable-2018-04-08 -> unstable-2018-06-17
Date: Sat, 21 Oct 2023 23:22:10 +0000
Message-ID: <262363.rc1367810593@nixpkgs.nixlore.dev>
In-Reply-To: <262363.patch.47a731673c55@nixpkgs.nixlore.dev>
References: <262363@nixpkgs.nixlore.dev> <262363.patch.47a731673c55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262363#discussion_r1367810593
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/CoreSymbolication/default.nix b/pkgs/os-specific/darwin/CoreSymbolication/default.nix
> @@ -1,19 +1,23 @@
> [...]
> +  version = "unstable-2018-06-17";
>  
>    src = fetchFromGitHub {
> -    repo = name;
> +    repo = "CoreSymbolication";
>      owner = "matthewbauer";
>      rev = "671fcb66c82eac1827f3f53dc4cc4e9b1b94da0a";
>      sha256 = "0qpw46gwgjxiwqqjxksb8yghp2q8dwad6hzaf4zl82xpvk9n5ahj";

```suggestion
    rev = "24c87c23664b3ee05dc7a5a87d647ae476a680e4";
    hash = "sha256-PzvLq94eNhP0+rLwGMKcMzxuD6MlrNI7iT/eV0obtSE=";
```

`671fcb6` corresponds to a commit in April 2018. Did you mean `24c87c2` instead?
