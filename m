From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.premailer: drop nose dependency
Date: Thu, 22 Aug 2024 14:30:33 +0000
Message-ID: <330702.rc1727173386@nixpkgs.nixlore.dev>
In-Reply-To: <330702.patch.0aa752df930b@nixpkgs.nixlore.dev>
References: <330702@nixpkgs.nixlore.dev> <330702.patch.0aa752df930b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330702#discussion_r1727173386
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/premailer/default.nix b/pkgs/development/python-modules/premailer/default.nix
> @@ -1,40 +1,54 @@
> [...]
> +    hash = "sha256-8ALdpR3aIDg0wP+JYCPY1f7mEJgdJm8xlLlgGpa0Sa4=";
>    };
>  
> -  buildInputs = [
> -    mock
> -    nose
> +  patches = [
> +    (fetchpatch2 {

```suggestion
    # https://github.com/peterbe/premailer/pull/288
    (fetchpatch2 {
```
