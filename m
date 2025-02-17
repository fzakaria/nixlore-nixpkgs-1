From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfixadmin: 3.3.13 -> 3.3.15
Date: Mon, 17 Feb 2025 03:56:09 +0000
Message-ID: <367821.rc1957549015@nixpkgs.nixlore.dev>
In-Reply-To: <367821.patch.e8c99baedce6@nixpkgs.nixlore.dev>
References: <367821@nixpkgs.nixlore.dev> <367821.patch.e8c99baedce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367821#discussion_r1957549015
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postfixadmin/package.nix b/pkgs/by-name/po/postfixadmin/package.nix
> @@ -2,13 +2,13 @@
> [...]
>    pname = "postfixadmin";
> -  version = "3.3.13";
> +  version = "3.3.15";
>  
>    src = fetchFromGitHub {
>      owner = pname;
>      repo = pname;
>      rev = "${pname}-${version}";

```suggestion
    owner = "postfixadmin";
    repo = "postfixadmin";
    rev = "postfixadmin-${version}";
```
#277994
