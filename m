From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zapret: 0-unstable-2024-08-01 -> 67
Date: Mon, 28 Oct 2024 15:00:31 +0000
Message-ID: <348160.rc1819230503@nixpkgs.nixlore.dev>
In-Reply-To: <348160.patch.308b635fee33@nixpkgs.nixlore.dev>
References: <348160@nixpkgs.nixlore.dev> <348160.patch.308b635fee33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348160#discussion_r1819230503
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zapret/package.nix b/pkgs/by-name/za/zapret/package.nix
> @@ -15,38 +15,44 @@
> [...]
> +  version = "65.1";
>  
>    src = fetchFromGitHub {
>      owner = "bol-van";
>      repo = "zapret";
> -    rev = "9cf72b7c68f6a7c80dfddc6c1cf6d6db32718376";
> -    hash = "sha256-8cqKCNYLLkZXlwrybKUPG6fLd7gmf8zV9tjWoTxAwIY=";
> +    rev = "refs/tags/v65.1";

```suggestion
    rev = "refs/tags/v${finalAttrs.version}";
```
