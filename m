From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spl: init at 0.3.2
Date: Sat, 07 Sep 2024 01:08:43 +0000
Message-ID: <340203.rc1747849565@nixpkgs.nixlore.dev>
In-Reply-To: <340203.patch.b4cc989874b7@nixpkgs.nixlore.dev>
References: <340203@nixpkgs.nixlore.dev> <340203.patch.b4cc989874b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340203#discussion_r1747849565
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spl/package.nix b/pkgs/by-name/sp/spl/package.nix
> @@ -0,0 +1,29 @@
> +{
> +  pkgs,

```suggestion
  lib,
  fetchgit,
  rustPlatform,
```
