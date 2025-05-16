From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openwebrx: 1.2.2 -> 1.2.82, switch to github.com/luarvique fork
Date: Fri, 16 May 2025 20:07:45 +0000
Message-ID: <401555.rc2093619045@nixpkgs.nixlore.dev>
In-Reply-To: <401555.patch.c7dcbfe9e2db@nixpkgs.nixlore.dev>
References: <401555@nixpkgs.nixlore.dev> <401555.patch.c7dcbfe9e2db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401555#discussion_r2093619045
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycsdr/default.nix b/pkgs/development/python-modules/pycsdr/default.nix
> @@ -23,8 +23,8 @@ buildPythonPackage rec {
>    doCheck = false;
>    pythonImportsCheck = [ "pycsdr" ];
>  
> -  meta = {
> -    homepage = "https://github.com/jketterl/pycsdr";
> +  meta = with lib; {

```suggestion
  meta = {
```
??
