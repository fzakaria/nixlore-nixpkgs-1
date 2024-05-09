From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] brainflow: init at 5.12.1
Date: Thu, 09 May 2024 22:04:52 +0000
Message-ID: <303718.rc1596032913@nixpkgs.nixlore.dev>
In-Reply-To: <303718@nixpkgs.nixlore.dev>
References: <303718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303718#discussion_r1596032913
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/brainflow/default.nix b/pkgs/development/python-modules/brainflow/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +        typish
> +      ];
> +
> +      disabledTestPaths = [
> +        "tests/test_functions/test_get_type.py"
> +        "tests/test_functions/test_py_type.py"
> +      ];
> +    }))

This is horrible. If there's a way to make this less horrible, let me know, please!
