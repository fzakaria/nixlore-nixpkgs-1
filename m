From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mkPythonEditablePackage: init
Date: Tue, 03 Sep 2024 11:22:02 +0000
Message-ID: <339228.rc1741886129@nixpkgs.nixlore.dev>
In-Reply-To: <339228.patch.de1fdc9fe0ed@nixpkgs.nixlore.dev>
References: <339228@nixpkgs.nixlore.dev> <339228.patch.de1fdc9fe0ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339228#discussion_r1741886129
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -374,6 +374,40 @@ mkPythonMetaPackage {
> [...]
> +      };
> +    };
> +  };
> +
> +  pythonEnv =  testPython.withPackages (ps: [ ps.my-editable ]);
> +
> +in pkgs.mkShell {
> +  packages [ pythonEnv ];

```suggestion
  packages = [ pythonEnv ];
```
