From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azote: init at 1.12.9
Date: Tue, 28 May 2024 22:43:55 +0000
Message-ID: <315453.rc1617965953@nixpkgs.nixlore.dev>
In-Reply-To: <315453.rc1617964928@nixpkgs.nixlore.dev>
References: <315453@nixpkgs.nixlore.dev> <315453.rc1617964928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315453#discussion_r1617965953
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azote/package.nix b/pkgs/by-name/az/azote/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +  # x11
> +  x11Support ? true,
> +  feh,
> +  maim,
> +  slop,
> +  xorg,
> +}:
> +python3.pkgs.buildPythonApplication rec {

I think `buildPythonApplication` doesn't support `finalAttrs` pattern yet.

```
error: value is a function while a set was expected
```
