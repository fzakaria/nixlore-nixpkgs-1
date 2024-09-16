From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ifcopenshell: 240611 -> 0.7.10, fix build and activate most tests
Date: Mon, 16 Sep 2024 15:39:41 +0000
Message-ID: <312381.rc1761396172@nixpkgs.nixlore.dev>
In-Reply-To: <312381.patch.7e80e03551c8@nixpkgs.nixlore.dev>
References: <312381@nixpkgs.nixlore.dev> <312381.patch.7e80e03551c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312381#discussion_r1761396172
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ifcopenshell/default.nix b/pkgs/development/python-modules/ifcopenshell/default.nix
> @@ -1,62 +1,178 @@
> [...]
> +    hash = "sha256-cRzv07T5VN5aTjMtAlLGbvI3c4SL0lfzCn/W6f/vdBY=";
>    };
>  
>    nativeBuildInputs = [
> -    gcc10
> +    # c++
>      cmake
> +    gcc10

Where is the version requirement mentioned/ Why is it needed? Please add a comment.
