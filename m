From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.geventhttpclient: 2.3.1 -> 2.3.3
Date: Sun, 05 Jan 2025 15:23:09 +0000
Message-ID: <370939.rc1903292158@nixpkgs.nixlore.dev>
In-Reply-To: <370939.patch.900349d854bd@nixpkgs.nixlore.dev>
References: <370939@nixpkgs.nixlore.dev> <370939.patch.900349d854bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370939#discussion_r1903292158
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geventhttpclient/default.nix b/pkgs/development/python-modules/geventhttpclient/default.nix
> @@ -49,7 +49,7 @@ buildPythonPackage rec {
>    __darwinAllowLocalNetworking = true;
>  
>    preCheck = ''
> -    rm -rf geventhttpclient
> +    rm -rf src/geventhttpclient
>    '';

This should no longer be necessary.
