From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pint: init at 0.51.0
Date: Fri, 08 Dec 2023 21:22:42 +0000
Message-ID: <272939.rc1421036774@nixpkgs.nixlore.dev>
In-Reply-To: <272939.patch.3b9470078c77@nixpkgs.nixlore.dev>
References: <272939@nixpkgs.nixlore.dev> <272939.patch.3b9470078c77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272939#discussion_r1421036774
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pint/package.nix b/pkgs/by-name/pi/pint/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  ];
> +
> +  doCheck = false;
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests.version = testers.testVersion {
> +      inherit version;

This function already sources the version to test for from the package

https://github.com/NixOS/nixpkgs/blob/366b54b81097701b05276d1b9b63622c558abe17/pkgs/build-support/testers/default.nix#L59-L61

```suggestion
```
