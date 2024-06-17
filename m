From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deltachat-desktop: 1.44.1 -> 1.46.0 (fix build and outdated electron)
Date: Mon, 17 Jun 2024 16:15:12 +0000
Message-ID: <320554.rc1643071789@nixpkgs.nixlore.dev>
In-Reply-To: <320554.patch.d768c06184d9@nixpkgs.nixlore.dev>
References: <320554@nixpkgs.nixlore.dev> <320554.patch.d768c06184d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320554#discussion_r1643071789
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/deltachat-cursed/default.nix b/pkgs/applications/networking/instant-messengers/deltachat-cursed/default.nix
> @@ -7,15 +7,15 @@
> [...]
>      owner = "adbenitez";
>      repo = "deltachat-cursed";
>      rev = "v${version}";
> -    hash = "sha256-1QNhNPa6ZKn0lGQXs/cmfdSFHscwlYwFC/2DpnMoHvY=";
> +    hash = "sha256-z4JKe5soR4FdIn8hugxtnxQr/9V8m8a7QRzE1liIexc=";
>    };
>  
>    nativeBuildInputs = with python3.pythonOnBuildForHost.pkgs; [

```suggestion
  build-system = with python3.pythonOnBuildForHost.pkgs; [
```
