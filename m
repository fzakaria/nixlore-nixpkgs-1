From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] entangled: init at 2.1.12
Date: Mon, 24 Mar 2025 13:18:10 +0000
Message-ID: <357554.rc2010165932@nixpkgs.nixlore.dev>
In-Reply-To: <357554.patch.d13074d50021@nixpkgs.nixlore.dev>
References: <357554@nixpkgs.nixlore.dev> <357554.patch.d13074d50021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357554#discussion_r2010165932
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/entangled/package.nix b/pkgs/by-name/en/entangled/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    mawk
> +    pyyaml
> +    watchdog
> +    pexpect
> +    tomlkit
> +    copier
> +  ];
> +

```suggestion
  nativeCheckInputs = with python3Packages; [
    pytestCheckHook
    git
  ];
```
To run the test suite
