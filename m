From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podget: init at 1.0.0
Date: Thu, 19 Jun 2025 18:18:04 +0000
Message-ID: <418219.rc2157486279@nixpkgs.nixlore.dev>
In-Reply-To: <418219.patch.873f2407d61d@nixpkgs.nixlore.dev>
References: <418219@nixpkgs.nixlore.dev> <418219.patch.873f2407d61d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418219#discussion_r2157486279
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podget/package.nix b/pkgs/by-name/po/podget/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    pname = "podget";
> +    version = "1.0.0";
> +
> +    src = fetchFromGitHub {
> +      owner = "dvehrs";
> +      repo = "podget";
> +      rev = "V${finalAttrs.version}";
> +      sha256 = "sha256-0I42UPWTdSzfRJodB1v3BNI5vwt8GRGpHR7eACoR9YQ=";

```suggestion
      tag = "V${finalAttrs.version}";
      tag = "sha256-0I42UPWTdSzfRJodB1v3BNI5vwt8GRGpHR7eACoR9YQ=";
```
