From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs-redirects: init
Date: Wed, 20 Nov 2024 15:16:38 +0000
Message-ID: <357383.rc1850504012@nixpkgs.nixlore.dev>
In-Reply-To: <357383.rc1849037968@nixpkgs.nixlore.dev>
References: <357383@nixpkgs.nixlore.dev> <357383.rc1849037968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357383#discussion_r1850504012
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-render-docs-redirects/package.nix b/pkgs/by-name/ni/nixos-render-docs-redirects/package.nix
> @@ -0,0 +1,18 @@
> +{ lib, python3 }:
> +
> +python3.pkgs.buildPythonApplication {
> +  pname = "nixos-render-docs-redirects";

That's really not important here, and if we provide a manual-specific wrapper in the devshell, *that* can be called `nixpkgs-manual` and `nixos-manual`. Then it would look like

```bash
nixpkgs-manual move-content foo bar.html
```
