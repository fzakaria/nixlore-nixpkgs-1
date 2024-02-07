From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] sourcehut: update all components
Date: Wed, 07 Feb 2024 13:28:02 +0000
Message-ID: <286993.rc1481475442@nixpkgs.nixlore.dev>
In-Reply-To: <286993.patch.62854c0103b3@nixpkgs.nixlore.dev>
References: <286993@nixpkgs.nixlore.dev> <286993.patch.62854c0103b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286993#discussion_r1481475442
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/todo.nix b/pkgs/applications/version-management/sourcehut/todo.nix
> @@ -12,31 +12,35 @@
> [...]
> +  gqlgen = import ./fix-gqlgen-trimpath.nix { inherit unzip; gqlgenVersion = "0.17.36"; };
>  
>    src = fetchFromSourcehut {
>      owner = "~sircmpwn";
>      repo = "todo.sr.ht";
>      rev = version;
> -    sha256 = "sha256-j12pCGfKf6+9R8NOBIrH2V4OuSMuncU6S1AMWFVoHts=";
> +    sha256 = "sha256-BPJ1M9dX+xNIw++VZ0Si/rjnfI9BY95TE2o+u7JRVAU=";

```suggestion
    hash = "sha256-BPJ1M9dX+xNIw++VZ0Si/rjnfI9BY95TE2o+u7JRVAU=";
```
