From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] treewide: replace name with pname
Date: Sat, 15 Jun 2024 07:44:15 +0000
Message-ID: <315183.rc1640863560@nixpkgs.nixlore.dev>
In-Reply-To: <315183.patch.614630b7381c@nixpkgs.nixlore.dev>
References: <315183@nixpkgs.nixlore.dev> <315183.patch.614630b7381c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315183#discussion_r1640863560
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/pacup/default.nix b/pkgs/tools/package-management/pacup/default.nix
> @@ -4,13 +4,13 @@
> [...]
> +  pname = "pacup";
>    version = "2.0.0";
>    format = "pyproject";
>  
>    src = fetchFromGitHub {
>      owner = "pacstall";
> -    repo = name;
> +    repo = pname;

```suggestion
    repo = "pacup";
```
