From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metals: 1.4.2 -> 1.5.0
Date: Wed, 22 Jan 2025 20:03:24 +0000
Message-ID: <375872.rc1925894736@nixpkgs.nixlore.dev>
In-Reply-To: <375872.patch.9970d1feec85@nixpkgs.nixlore.dev>
References: <375872@nixpkgs.nixlore.dev> <375872.patch.9970d1feec85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375872#discussion_r1925894736
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/metals/package.nix b/pkgs/by-name/me/metals/package.nix
> @@ -6,10 +6,9 @@
>    makeWrapper,
>    setJavaClassPath,
>  }:
> -

Seems like an accidental deletion, would prefer to keep this line break
