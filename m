From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azure-cli: 2.53.0 -> 2.53.1, dependency cleanup
Date: Mon, 30 Oct 2023 14:09:09 +0000
Message-ID: <263909.rc1376284150@nixpkgs.nixlore.dev>
In-Reply-To: <263909.patch.04a55352f895@nixpkgs.nixlore.dev>
References: <263909@nixpkgs.nixlore.dev> <263909.patch.04a55352f895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263909#discussion_r1376284150
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycomposefile/default.nix b/pkgs/development/python-modules/pycomposefile/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ];
> +
> +  doCheck = false; # tests are broken
> +
> +  meta = with lib; {
> +    description = "Python library for structured deserialization of Docker Compose files";
> +    homepage = "https://github.com/smurawski/pycomposefile";
> +    licenses = licenses.mit;

```suggestion licenses = licenses.mit;
    license = licenses.mit;
```
