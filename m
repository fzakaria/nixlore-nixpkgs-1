From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pretix-banktool: init at 1.0.0
Date: Tue, 06 Aug 2024 20:33:16 +0000
Message-ID: <332813.rc1706080805@nixpkgs.nixlore.dev>
In-Reply-To: <332813.patch.a30d7bea2c0e@nixpkgs.nixlore.dev>
References: <332813@nixpkgs.nixlore.dev> <332813.patch.a30d7bea2c0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332813#discussion_r1706080805
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/pretix-banktool/package.nix b/pkgs/by-name/pr/pretix-banktool/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  doCheck = false; # no tests
> +
> +  pythonImportsCheck = [ "pretix_banktool" ];
> +
> +  meta = with lib; {
> +    description = "Automatic bank data upload tool for pretix (with FinTS client";
> +    homepage = "https://github.com/pretix/pretix-banktool/tree/master";

```suggestion
    homepage = "https://github.com/pretix/pretix-banktool";
```
