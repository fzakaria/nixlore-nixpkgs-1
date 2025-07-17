From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passmenu-otp: init at 0-unstable-2019-04-21
Date: Thu, 17 Jul 2025 01:12:41 +0000
Message-ID: <395028.rc2211932898@nixpkgs.nixlore.dev>
In-Reply-To: <395028.patch.0fb2c445002c@nixpkgs.nixlore.dev>
References: <395028@nixpkgs.nixlore.dev> <395028.patch.0fb2c445002c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395028#discussion_r2211932898
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passmenu-otp/package.nix b/pkgs/by-name/pa/passmenu-otp/package.nix
> @@ -0,0 +1,41 @@
> +{
> +  stdenv,
> +  lib,
> +  pkgs,

```suggestion
  dmenu,
  pass,
```
