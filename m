From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] adding coqPackages.ssprove
Date: Thu, 02 May 2024 12:29:30 +0000
Message-ID: <306981.rc1587553367@nixpkgs.nixlore.dev>
In-Reply-To: <306981.patch.e829e10293e7@nixpkgs.nixlore.dev>
References: <306981@nixpkgs.nixlore.dev> <306981.patch.e829e10293e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306981#discussion_r1587553367
X-GitHub-Login: vbgl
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

```suggestion
```

Is all of `mathcomp` really needed?
