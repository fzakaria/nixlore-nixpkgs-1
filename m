From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotcopy: init at 0.2.14
Date: Wed, 06 Mar 2024 02:02:35 +0000
Message-ID: <293622.rc1513716222@nixpkgs.nixlore.dev>
In-Reply-To: <293622.rc1513697094@nixpkgs.nixlore.dev>
References: <293622@nixpkgs.nixlore.dev> <293622.rc1513697094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293622#discussion_r1513716222
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dotcopy/package.nix b/pkgs/by-name/do/dotcopy/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  doCheck = false;
> +  vendorSha256 = null;
> +
> +  subPackages = [ "." ];
> +
> +  meta = with lib; {
> +    description = "A linux dotfile manager";
> +    homepage = "https://dotcopy.firesquid.co";

```suggestion
    homepage = "https://dotcopy.firesquid.com/";
```
