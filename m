From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] live-server: init at 0.7.0
Date: Fri, 26 Jul 2024 22:21:27 +0000
Message-ID: <330279.rc1693649897@nixpkgs.nixlore.dev>
In-Reply-To: <330279.patch.0aca8d3568d4@nixpkgs.nixlore.dev>
References: <330279@nixpkgs.nixlore.dev> <330279.patch.0aca8d3568d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330279#discussion_r1693649897
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/live-server/package.nix b/pkgs/by-name/li/live-server/package.nix
> @@ -0,0 +1,35 @@
> +{
> +  lib,
> +  rustPlatform,

```suggestion
  lib,
  stdenv,
  rustPlatform,
  darwin,
```
