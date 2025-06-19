From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.python-olm: drop unused dependency future
Date: Thu, 19 Jun 2025 01:35:10 +0000
Message-ID: <417979.rc2155840312@nixpkgs.nixlore.dev>
In-Reply-To: <417979.patch.35255036415c@nixpkgs.nixlore.dev>
References: <417979@nixpkgs.nixlore.dev> <417979.patch.35255036415c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417979#discussion_r2155840312
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-olm/default.nix b/pkgs/development/python-modules/python-olm/default.nix
> @@ -25,7 +24,6 @@ buildPythonPackage {
>  
>    propagatedBuildInputs = [

```suggestion
  dependencies = [
```
