From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dissect-esedb: refactor
Date: Sun, 25 May 2025 02:19:15 +0000
Message-ID: <410650.rc2106064408@nixpkgs.nixlore.dev>
In-Reply-To: <410650.patch.35575d58827e@nixpkgs.nixlore.dev>
References: <410650@nixpkgs.nixlore.dev> <410650.patch.35575d58827e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410650#discussion_r2106064408
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dissect-esedb/default.nix b/pkgs/development/python-modules/dissect-esedb/default.nix
> @@ -21,7 +21,7 @@ buildPythonPackage rec {
>      owner = "fox-it";
>      repo = "dissect.esedb";
>      tag = version;
> -    hash = "sha256-FuJZambygHBBDxmHk2bZ3oJiuB4ca9aduSXqxiBQWIA=";
> +    hash = "sha256-jLv62/3U89sbmcHAA2YYwVPLlLj85nMn4PRE565ppw4=";
>    };
>  
>    nativeBuildInputs = [

```suggestion
  build-system = [
```
and `dependencies`
