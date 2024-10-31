From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gower: init at 0.1.2
Date: Thu, 31 Oct 2024 15:26:23 +0000
Message-ID: <350747.rc1824674134@nixpkgs.nixlore.dev>
In-Reply-To: <350747.rc1824611605@nixpkgs.nixlore.dev>
References: <350747@nixpkgs.nixlore.dev> <350747.rc1824611605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350747#discussion_r1824674134
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gower/default.nix b/pkgs/development/python-modules/gower/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  scipy,
> +  pandas,
> +}:
> +
> +buildPythonPackage rec {
> +
> +  pname = "gower";
> +  version = "0.1.2";

Opened the PR upstream: https://github.com/wwwjk366/gower/pull/19

should we wait for it to be merged, or should I include this patch in this PR and then remove it once it's merged?
