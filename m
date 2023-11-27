From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.amazon-ion: 0.10.0 -> 0.11.2
Date: Mon, 27 Nov 2023 18:53:01 +0000
Message-ID: <270380.rc1406610060@nixpkgs.nixlore.dev>
In-Reply-To: <270380.patch.a5eac6f91ac7@nixpkgs.nixlore.dev>
References: <270380@nixpkgs.nixlore.dev> <270380.patch.a5eac6f91ac7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270380#discussion_r1406610060
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/amazon-ion/default.nix b/pkgs/development/python-modules/amazon-ion/default.nix
> @@ -1,54 +1,69 @@
> [...]
> +
>    pythonImportsCheck = [
>      "amazon.ion"
>    ];
>  
>    meta = with lib; {
>      description = "Python implementation of Amazon Ion";
>      homepage = "https://github.com/amzn/ion-python";

```suggestion
    homepage = "https://github.com/amazon-ion/ion-python";
```
