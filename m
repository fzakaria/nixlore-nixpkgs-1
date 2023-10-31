From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcuboot-imgtool: init at 1.10.0
Date: Tue, 31 Oct 2023 00:35:12 +0000
Message-ID: <264443.rc1376930689@nixpkgs.nixlore.dev>
In-Reply-To: <264443@nixpkgs.nixlore.dev>
References: <264443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264443#discussion_r1376930689
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imgtool/default.nix b/pkgs/development/python-modules/imgtool/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  propagatedBuildInputs = [
> +    cbor2
> +    click
> +    cryptography
> +    intelhex
> +  ];
> +
> +  pythonImportsCheck = [ "imgtool" ];

```suggestion
  pythonImportsCheck = [ "imgtool" ];
  
  doCheck = false;
```

No tests? Then disable the check phase.
