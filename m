From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add speakeasy-cli package
Date: Wed, 03 Jan 2024 12:10:33 +0000
Message-ID: <278467.rc1440382045@nixpkgs.nixlore.dev>
In-Reply-To: <278467@nixpkgs.nixlore.dev>
References: <278467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278467#discussion_r1440382045
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/speakeasy-cli/default.nix b/pkgs/tools/admin/speakeasy-cli/default.nix
> @@ -0,0 +1,101 @@
> +{ pkgs
> +, lib

```suggestion
{ lib
```
pkgs is not needed, and it is also not being used.
