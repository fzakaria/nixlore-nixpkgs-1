From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.rospkg: init at 1.6.0
Date: Mon, 28 Apr 2025 17:47:36 +0000
Message-ID: <401730.rc2064180998@nixpkgs.nixlore.dev>
In-Reply-To: <401730.patch.2b0fb592f10e@nixpkgs.nixlore.dev>
References: <401730@nixpkgs.nixlore.dev> <401730.patch.2b0fb592f10e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401730#discussion_r2064180998
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rospkg/default.nix b/pkgs/development/python-modules/rospkg/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    pyyaml
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  doCheck = true;

Setting `doCheck` does nothing in python derivations.
https://github.com/NixOS/nixpkgs/blob/62dc652c52fd7343de890e430f8021d2afa6624a/pkgs/development/interpreters/python/mk-python-derivation.nix#L389
