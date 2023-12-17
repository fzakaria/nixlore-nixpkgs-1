From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jiten: cherry-pick test fix from upstream
Date: Sun, 17 Dec 2023 22:19:55 +0000
Message-ID: <274349.rc1429289647@nixpkgs.nixlore.dev>
In-Reply-To: <274349.rc1429187734@nixpkgs.nixlore.dev>
References: <274349@nixpkgs.nixlore.dev> <274349.rc1429187734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274349#discussion_r1429289647
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/jiten/default.nix b/pkgs/applications/misc/jiten/default.nix
> @@ -27,6 +27,10 @@ python3.pkgs.buildPythonApplication rec {
>      sha256 = "16sz8i0sw7ggy6kijcx4qyl2zr6xj789x4iav0yyllx12dfgp5b1";
>    };
>  
> +  patches = [
> +    ./cookie-fix.patch

thanks, good thought. done.
