From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autosuspend: 6.1.1 -> 7.0.0
Date: Tue, 30 Apr 2024 17:08:21 +0000
Message-ID: <307804.rc1585218399@nixpkgs.nixlore.dev>
In-Reply-To: <307804.patch.3b7eb42bff75@nixpkgs.nixlore.dev>
References: <307804@nixpkgs.nixlore.dev> <307804.patch.3b7eb42bff75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307804#discussion_r1585218399
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autosuspend/package.nix b/pkgs/by-name/au/autosuspend/package.nix
> @@ -7,15 +7,15 @@
>  
>  python3.pkgs.buildPythonApplication rec {
>    pname = "autosuspend";
> -  version = "6.1.1";
> +  version = "7.0.0";
>  
>    disabled = python3.pythonOlder "3.8";

```suggestion
  disabled = python3.pythonOlder "3.10";
```
