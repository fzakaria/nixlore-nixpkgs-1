From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytask: init at 0.5.1
Date: Thu, 01 Aug 2024 02:50:26 +0000
Message-ID: <321304.rc1699326208@nixpkgs.nixlore.dev>
In-Reply-To: <321304.rc1694344151@nixpkgs.nixlore.dev>
References: <321304@nixpkgs.nixlore.dev> <321304.rc1694344151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321304#discussion_r1699326208
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytask/default.nix b/pkgs/development/python-modules/pytask/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    git
> +    deepdiff
> +    nbmake
> +    pexpect
> +    pytest-cov

Yes, please.
