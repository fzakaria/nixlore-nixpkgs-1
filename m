From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-provider-aws: init at 1.28.11
Date: Sun, 22 Nov 2026 09:15:53 +0000
Message-ID: <273001.rc4657485984@nixpkgs.nixlore.dev>
In-Reply-To: <273001.patch.24d741035f6b@nixpkgs.nixlore.dev>
References: <273001@nixpkgs.nixlore.dev> <273001.patch.24d741035f6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273001#discussion_r4657485984
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloud-provider-aws/package.nix b/pkgs/by-name/cl/cloud-provider-aws/package.nix
> @@ -0,0 +1,41 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  nixosTests,
> +  ...

```suggestion
```
