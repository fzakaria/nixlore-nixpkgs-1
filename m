From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iina: add wrapper for iina-cli
Date: Wed, 03 Jan 2024 01:05:36 +0000
Message-ID: <278174.rc1439989863@nixpkgs.nixlore.dev>
In-Reply-To: <278174.patch.0397122a6194@nixpkgs.nixlore.dev>
References: <278174@nixpkgs.nixlore.dev> <278174.patch.0397122a6194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278174#discussion_r1439989863
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/iina/default.nix b/pkgs/applications/video/iina/default.nix
> @@ -3,8 +3,8 @@
>  , stdenv
>  , undmg
>  , nix-update-script
> +,
>  }:

```suggestion
}:

```
