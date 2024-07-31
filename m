From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtimelog: unstable-2023-10-05 -> 0.12.0
Date: Wed, 31 Jul 2024 07:36:41 +0000
Message-ID: <331219.rc1698044585@nixpkgs.nixlore.dev>
In-Reply-To: <331219.patch.dd7198480710@nixpkgs.nixlore.dev>
References: <331219@nixpkgs.nixlore.dev> <331219.patch.dd7198480710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331219#discussion_r1698044585
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtimelog/package.nix b/pkgs/by-name/gt/gtimelog/package.nix
> @@ -4,14 +4,14 @@
> [...]
>    format = "setuptools";
>  
>    src = fetchFromGitHub {
>      owner = pname;
>      repo = pname;
> -    rev = "ba606cbe8eef0e3dc098c6ab3bcbe381bf7ef410";
> -    hash = "sha256-+iBHfbUJtAtI/vcHj0Y8f9OxAp1SnhQyMqedVzSYPZQ=";
> +    rev = version;

```suggestion
    rev = "refs/tags/${version}";
```
