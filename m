From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.omemo: init at 1.2.0, python3Packages.twomemo: init at 1.1.0, python3Packages.oldmemo: init at 1.1.0
Date: Tue, 20 May 2025 15:42:42 +0000
Message-ID: <407423.rc2098307282@nixpkgs.nixlore.dev>
In-Reply-To: <407423.patch.0ff91555fb57@nixpkgs.nixlore.dev>
References: <407423@nixpkgs.nixlore.dev> <407423.patch.0ff91555fb57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407423#discussion_r2098307282
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oldmemo/default.nix b/pkgs/development/python-modules/oldmemo/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    protobuf
> +    xmlschema
> +  ];
> +
> +  pythonImportsCheck = [
> +    "oldmemo"
> +    "oldmemo.etree"
> +  ];

Just importing this will be enough, I imagine

```suggestion
  pythonImportsCheck = [
    "oldmemo"
  ];
```
