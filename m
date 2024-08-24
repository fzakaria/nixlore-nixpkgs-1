From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gcalcli: enable tests
Date: Sat, 24 Aug 2024 01:29:03 +0000
Message-ID: <336883.rc1729648119@nixpkgs.nixlore.dev>
In-Reply-To: <336883.patch.fcfb3a1106c3@nixpkgs.nixlore.dev>
References: <336883@nixpkgs.nixlore.dev> <336883.patch.fcfb3a1106c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336883#discussion_r1729648119
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gcalcli/default.nix b/pkgs/applications/misc/gcalcli/default.nix
> @@ -20,13 +25,19 @@ buildPythonApplication rec {
>    '';
>  
>    propagatedBuildInputs = [

```suggestion
  dependencies = with python3.pkgs; [
```
