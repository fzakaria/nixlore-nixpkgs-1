From: "sertel" <sertel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] adding coqPackages.ssprove
Date: Thu, 02 May 2024 12:37:55 +0000
Message-ID: <306981.rc1587565613@nixpkgs.nixlore.dev>
In-Reply-To: <306981.rc1587553367@nixpkgs.nixlore.dev>
References: <306981@nixpkgs.nixlore.dev> <306981.rc1587553367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306981#discussion_r1587565613
X-GitHub-Login: sertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/ssprove/default.nix b/pkgs/development/coq-modules/ssprove/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  releaseRev = v: "v${v}";
> +
> +  release."0.2.0".sha256 = "sha256-GDkWH0LUsW165vAUoYC5of9ndr0MbfBtmrPhsJVXi3o=";
> +  release."0.1.0".sha256 = "sha256-Yj+k+mBsudi3d6bRVlZLyM4UqQnzAX5tHvxtKoIuNTE=";
> +
> +  propagatedBuildInputs = [equations
> +                           mathcomp

Does it matter?
It always loads all of mathcomp, as far as I understand `coqPackages.nix`.
