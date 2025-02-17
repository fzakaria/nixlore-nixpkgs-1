From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calligraplan: init at 3.3.0
Date: Mon, 17 Feb 2025 06:30:24 +0000
Message-ID: <376426.rc1957683448@nixpkgs.nixlore.dev>
In-Reply-To: <376426.patch.8612d22fc7fb@nixpkgs.nixlore.dev>
References: <376426@nixpkgs.nixlore.dev> <376426.patch.8612d22fc7fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376426#discussion_r1957683448
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calligraplan/package.nix b/pkgs/by-name/ca/calligraplan/package.nix
> @@ -0,0 +1,58 @@
> +{
> +  stdenv,
> +  lib,

```suggestion
  lib,
  stdenv,
```
