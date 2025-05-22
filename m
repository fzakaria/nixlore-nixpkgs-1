From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.tracerite: add missing dep
Date: Thu, 22 May 2025 01:46:59 +0000
Message-ID: <409605.rc2101464257@nixpkgs.nixlore.dev>
In-Reply-To: <409605.patch.5fe8749c5151@nixpkgs.nixlore.dev>
References: <409605@nixpkgs.nixlore.dev> <409605.patch.5fe8749c5151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409605#discussion_r2101464257
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tracerite/default.nix b/pkgs/development/python-modules/tracerite/default.nix
> @@ -24,7 +25,10 @@ buildPythonPackage rec {
>  
>    nativeBuildInputs = [ setuptools-scm ];
>  
> -  propagatedBuildInputs = [ html5tagger ];
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```
