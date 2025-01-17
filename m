From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.genson: init at 1.3.0
Date: Fri, 17 Jan 2025 20:36:16 +0000
Message-ID: <335221.rc1920710965@nixpkgs.nixlore.dev>
In-Reply-To: <335221.patch.7f6ba9f71c47@nixpkgs.nixlore.dev>
References: <335221@nixpkgs.nixlore.dev> <335221.patch.7f6ba9f71c47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335221#discussion_r1920710965
X-GitHub-Login: SuperSandro2000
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

```suggestion
  disabledTests = [
    "not test_no_input"
  ];
```
