From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] napari: 0.4.18 -> 0.4.19
Date: Mon, 19 Feb 2024 09:32:35 +0000
Message-ID: <289733.rc1494253784@nixpkgs.nixlore.dev>
In-Reply-To: <289733.patch.50f78df6941d@nixpkgs.nixlore.dev>
References: <289733@nixpkgs.nixlore.dev> <289733.patch.50f78df6941d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289733#discussion_r1494253784
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/superqt/default.nix b/pkgs/development/python-modules/superqt/default.nix
> @@ -1,44 +1,44 @@
> [...]
>      typing-extensions
> -    pygments
>    ];
>  
> -  nativeCheckInputs = [ pytestCheckHook ];
> -
> -  doCheck = false; # Segfaults...
> -

I want to keep these lines because we have no way of knowing if the test failed or if we simply forgot to run the test.
