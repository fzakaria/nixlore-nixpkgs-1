From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jiten: cherry-pick test fix from upstream
Date: Sun, 17 Dec 2023 15:15:53 +0000
Message-ID: <274349.rc1429187734@nixpkgs.nixlore.dev>
In-Reply-To: <274349.patch.877de20d9264@nixpkgs.nixlore.dev>
References: <274349@nixpkgs.nixlore.dev> <274349.patch.877de20d9264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274349#discussion_r1429187734
X-GitHub-Login: Mic92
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

```suggestion
    # Potentially can be dropped after the next release
    # https://github.com/NixOS/nixpkgs/issues/271600
    ./cookie-fix.patch
```
