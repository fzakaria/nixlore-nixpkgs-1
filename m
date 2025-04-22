From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linien-gui: fix build
Date: Tue, 22 Apr 2025 13:54:30 +0000
Message-ID: <400799.rc2054175452@nixpkgs.nixlore.dev>
In-Reply-To: <400799.patch.1774663088df@nixpkgs.nixlore.dev>
References: <400799@nixpkgs.nixlore.dev> <400799.patch.1774663088df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400799#discussion_r2054175452
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linien-gui/package.nix b/pkgs/by-name/li/linien-gui/package.nix
> @@ -27,7 +55,7 @@ python3.pkgs.buildPythonApplication rec {
>      qt5.qtwayland
>    ];
>  
> -  propagatedBuildInputs = with python3.pkgs; [
> +  propagatedBuildInputs = with python.pkgs; [

```suggestion
  dependencies = with python.pkgs; [
```
