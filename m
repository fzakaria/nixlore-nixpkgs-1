From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.genson: init at 1.3.0
Date: Sat, 18 Jan 2025 05:59:47 +0000
Message-ID: <335221.rc1920984944@nixpkgs.nixlore.dev>
In-Reply-To: <335221.rc1920710965@nixpkgs.nixlore.dev>
References: <335221@nixpkgs.nixlore.dev> <335221.rc1920710965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335221#discussion_r1920984944
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/genson/default.nix b/pkgs/development/python-modules/genson/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    jsonschema
> +    pytestCheckHook
> +  ];
> +
> +  pytestFlagsArray = [
> +    "test/"
> +    "-k 'not test_no_input'"
> +  ];

Problem now solved/
